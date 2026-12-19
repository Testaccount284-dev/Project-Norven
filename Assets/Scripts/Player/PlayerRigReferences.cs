using UnityEngine;

namespace ProjectNorven.Player
{
    /// <summary>
    /// Scene references for the local XR player rig.
    /// Assign the tracked head and hand transforms in the Unity Inspector.
    /// </summary>
    public sealed class PlayerRigReferences : MonoBehaviour
    {
        [Header("Tracked transforms")]
        [SerializeField] private Transform head;
        [SerializeField] private Transform leftHand;
        [SerializeField] private Transform rightHand;

        public Transform Head => head;
        public Transform LeftHand => leftHand;
        public Transform RightHand => rightHand;

        public bool HasRequiredReferences =>
            head != null && leftHand != null && rightHand != null;

        private void OnValidate()
        {
            if (head == null || leftHand == null || rightHand == null)
            {
                // Missing references are allowed while setting up the scene.
                // The movement controller should remain disabled until assigned.
            }
        }
    }
}
