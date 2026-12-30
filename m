Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798668547;
	b=AqH0qIdjLP2mbiFEnFoZnnPOeGg623OBR9QGR/uFg9xFp8ItNDIoq14fJvmVw8HQ4jgb
	 2bjjyhESTvLdjDVLDSBqK0Py+e/z4T98kvRv4VcDKb4p8Y78WXfcZ8bhv9uKtpKok4sM6
	 rmnD33V47nIQepnNYm1pWr67FWclhg4C239tg6O2HyEYUi4ZvBZdD47tRZ5Es76XiBRzW
	 cxulGpaiX2GR/td5oQWlpWQq/bVj49jA7gNfRw6hyDZpVU4YE+6qmNyU5GtXBXtgRcb+j
	 zQgsj4+XzsAxKra5lvLcP4IWgBUEJrJlPlD8i1sbjUUqe9gcLh05wQUG+oGK8pMjBZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668547;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=9b63ChanpBmkzzvPUpZfxa240OR8lqVki2AGdF8nJ10=;
	b=rz6Hwo2udJRJt6ElZ0DBRBvrex8AztCw7CabcL/t0V6bgfigqRIYUJmaqywG+qax0IIL
	 IIVtr/yzQ0nscLI0RAlWk+EkDaGKoakoRfu+OnYgJ/l8U8ir7Y8J6d0Q92GF9aqA0UuRc
	 5oo9NPCUjOp7rAzMhqKpSk7bLdItuXlSUUASOAorrnBaZC8igkxap6Z9w/zBfAfjfM8sX
	 TIy7EJyIRhEptS3/d+a9IymO+qbuL5+0ruqeS7e9S61dgXrcIJPzDDQzEkidUIQxbgmwn
	 0MCNbiBggk5huCEcK4MJ/LS0OTGWS205ytoBMqykbZpv7yy40INWIoCc298QWlBqWCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="h/3YH21o";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.57
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012057.outbound.protection.outlook.com [40.107.209.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A1C606A31F
	for <virtio-comment@lists.linux.dev>; Wed, 30 Dec 2026 22:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A1C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=h/3YH21o
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oMlUg2xcxQQlQfcSN22+tikASFfAl1EE5zA9cOtxjwdmPA8sReY/v1vQObYbH2xGI5HPgUmajBOCG1UEKqj10ElBYyem9MoXlw4gur/eVdieun8nLlUXCvT/2jQ2rrYhn7MDWnskCwvtnenYc3W9uR1rTRLv93QJq8t9MjU3a4xyh0zYqj6EzjDIas2GmQ8KdwV548s174rX2LGg6y73TnNjizBxsZYAItscgDIkIY1cdgW/4mSX0QZ2XKLc+Ex0sPhesLB/WnDnPu8Eox0sxTSVAst5tdTzisP5QQfqSzhE96WmCbowDN3SE8v8ceVTEcETIIXV8668ZnW+Bsbsug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9b63ChanpBmkzzvPUpZfxa240OR8lqVki2AGdF8nJ10=;
 b=ljMSfmpODORJ8T68l3RBKAPWEqpMfiHLWEExmwUgrvKv1ohCYZDxS0wLsln+xBGHNsC6JYElFrLE3Mdfh0p1y56lbDGyem1rz1GqwIyuIvezOCPF01pAqzgb3UsN1uSh/bIJH27cpN3HUYitmlZoa1uE1RrLLVJ1LkBsvWAWO6WbR/K90D5Clcg/N0DwbJ91xCVk0J5zUvZff54OnfYaDtHcnR60gwGGG3mu1pI7vBLnwvBvBv4u5GBqlExIg5nCqhKVjGwF+yX42ql2e6TvL8OfzJ6Fiav8H5MJTvelT0aZy5bFZvoNf5UaEtSJLmudRWvNCh5ckAaHMsKI6tfVug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9b63ChanpBmkzzvPUpZfxa240OR8lqVki2AGdF8nJ10=;
 b=h/3YH21oyp3QKFdriysrGybG6s+Kof+KiDrI/z4N26EJz3mYoNS8hJJJMzIEyOWMVNXGKTuGebFK++2GRse21fiD8UqFWEF3KB8fkKmjQR8Zo3GjGISifqxGTghaU6xJT9sqZQ4bzXgSiel+Lcav5D75YdanJrjd2OCH0ySdkyk=
Received: from CY8PR12CA0061.namprd12.prod.outlook.com (2603:10b6:930:4c::20)
 by CY8PR12MB7732.namprd12.prod.outlook.com (2603:10b6:930:87::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 22:09:01 +0000
Received: from CY5PEPF00000E84.namprd05.prod.outlook.com
 (2603:10b6:930:4c:cafe::3a) by CY8PR12CA0061.outlook.office365.com
 (2603:10b6:930:4c::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 22:09:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY5PEPF00000E84.mail.protection.outlook.com (10.167.247.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 22:09:00 +0000
Received: from AUSALIEM01.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 30 Dec
 2026 16:08:59 -0600
From: Amanda Liem <Amanda.Liem@amd.com>
To: <virtio-comment@lists.linux.dev>
CC: <mst@redhat.com>, <mvaralar@redhat.com>, <parav@nvidia.com>,
	<Nathaniel.McCallum@amd.com>, <Amanda.Liem@amd.com>
Subject: [PATCH v6] virtio-net: Add VIRTIO_NET_F_LABEL for a per-instance label
Date: Wed, 30 Dec 2026 16:08:53 -0600
Message-ID: <20261230220853.10537-1-Amanda.Liem@amd.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E84:EE_|CY8PR12MB7732:EE_
X-MS-Office365-Filtering-Correlation-Id: de4df20e-fe38-4976-77b5-08df66c18223
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|1800799024|82310400026|23010399003|36860700016|11063799006|56012099006|6133799003|18002099003|261022113327099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261021123027099003|261021135927099003|261028144727099003|261026140227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	uf0e0hpeYhd1+ZTdsLfXI38MZVAOucBIKcS3Inx83uFbbshXCnocfhw73wwCPEJ+6LIWnTk9AWkiWMOmfNzIg9fvdy5owoV+XIQeHene4tBlmdvPxAs18decF0hV7jsY0iL4h09QJKpwmk9DHk/TdT3BhiTA8vzjGU+Q89e1+Lt6fWdeJBExim2KDGuJscekpgNUPGFpxunFn0n62G2b3URgNX2LbE9554R0X5nuSYGyDG12iBH0PgwdZxl5wzMHJ4JF6yp2goPuoovM+h/O5CHUEXCVQX/mHYX4GOqePd7zv4jju0uG36RieYttjVoRV0w0Vxs6dxdd+ZcxI5SZMhwlCpgEp2rbXQdhJPcsyZv5yD16rukek5Zh5qcxqEkqxM1PGpuNRMizNcEnIs5QBEZfFYCGNXo06UzRyxPCBRY3dT74SI9aHf+C80n0t0nHasY269K5LgmfM9+OfdPtCnqZ5s6q/cFZq4c2IMkxiDOCM8FFwpnadIraElqANhcTUhHijOpc54XNS33jccnLFj+buqZXs/n48TujVp7ckLO6zTaRTZhAj7myORh4tFobiOqdVBFSuV0ux/IL7rj7WlCasEKH7Ri8BBRGAkuJF5Re5RVtYnLhU/GEXer9Ju3LLpz6PKXKCxkXv9OXcNjD0BbglvVYAlsPWEgBagfyo/0=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(1800799024)(82310400026)(23010399003)(36860700016)(11063799006)(56012099006)(6133799003)(18002099003)(261022113327099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021135927099003)(261028144727099003)(261026140227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	x5LVVb7nobFb8sjNfvOSeEppm+nwsMs4e3QPIpbrtApXj1uSzOHaldU5EH9FspFegw+qJfus5Bn6YWmNiMKAOZ/rF5YOFnsvUCSiZsGfoGa+ru18rrQcWSh5zIQ2lxDoVmO4dWL6S1VXpPvUinpNoItWYhy9nnFZniX3B0HWPtcd7R89iHvQItmlYqbuijJzkcywe6mpk2eoDcnQHOfZmbgDAIS4A3BawWyn6WS8V45Aapkgdq+LpcBplTuSEx/ZM7AfyjLGl6d7isHLhKTDYg7unVK5XsuaBphCHROEf6DuI9dBGmctPEeuaqmQ5ud2XNbxMA2CASsnMzlNxG8rVXUUdf4iPckD715Awj4nBBO/L2GP/nfi4UTR5D4oDxo+CGRfsymt7yE2SnuyQfyHp+95gh8wmYSQDai/FcsZZ9iaqy8FDCVFdIyqiArbib4F
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 22:09:00.7082
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: de4df20e-fe38-4976-77b5-08df66c18223
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E84.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7732

From: Nathaniel McCallum <nathaniel.mccallum@amd.com>

Add an optional, feature-gated label to the virtio-net device
configuration space: a short, read-only string describing a single device
instance. This field is modeled on VIRTIO_NET_F_MTU - it is static and
read at device initialization, without a control virtqueue.

Two read-only fields are appended to struct virtio_net_config, present
only when VIRTIO_NET_F_LABEL (net feature bit 71) is negotiated: label_len
(1..VIRTIO_NET_LABEL_MAX) and a fixed VIRTIO_NET_LABEL_MAX (64) octet
label buffer holding length-delimited, well-formed UTF-8 that is not
NUL-terminated. Two reserved octets follow, keeping a later appended field
64-bit aligned. A fixed buffer (not a flexible array) keeps future fields
appendable; existing offsets are unchanged.

A guest with several virtio-net devices uses the label to find which one
plays a role it requires - for example the device that receives inbound
connections on port 443 from the internet, which it cannot tell from the
device itself. The label names an out-of-band contract the guest expects.
The guest matches the presented label against the one the contract calls
for, so the label only locates a device and conveys no trust. A wrong
label can only deny the guest its device, a denial of service that is
always possible. It cannot make the guest trust a device the contract
would reject. A contract and its enforcement are outside the scope of this
specification.

Signed-off-by: Nathaniel McCallum <nathaniel.mccallum@amd.com>
Signed-off-by: Amanda Liem <Amanda.Liem@amd.com>
Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
---

Link: https://lore.kernel.org/virtio-comment/20260818170552.2127-1-Amanda.Liem@amd.com/ [v1]
Link: https://lore.kernel.org/virtio-comment/20260924153024.3362-1-Amanda.Liem@amd.com/ [v2]
Link: https://lore.kernel.org/virtio-comment/20261027154836.13778-1-Amanda.Liem@amd.com/ [v3]
Link: https://lore.kernel.org/virtio-comment/20261105174308.11982-1-Amanda.Liem@amd.com/ [v4]
Link: https://lore.kernel.org/virtio-comment/20261201050726.6049-1-Amanda.Liem@amd.com/ [v5]

v1 -> v2: add motivation and config-space-vs-CVQ rationale; fix the
  feature-bit note (Parav)
v2 -> v3: require label_len 1..MAX; spell out the over-length error as a
  device error with FAILED (Matias)
v3 -> v4:
  - Reframe: explain the purpose - the label names an out-of-band contract
    the guest expects and matches against to find its device - and that the
    label conveys no trust and need not be unique (Michael)
  - Drop the acknowledgements.tex change (Michael)
  - Remove "host" from the spec text; the device provides the label
    (Michael)
  - Pad struct virtio_net_config with 2 reserved octets so a field
    appended after the label stays 64-bit aligned (Michael)
  - Reword the comparison text as driver-side matching, drop "consumer"
    (Michael)
  - Note identical labels may occur in the same guest or in different
    guests (Matias)
  - Remove the informative security-considerations note; its one normative
    rule (no routing/identity/trust decision from the label) already lives
    in the driver requirements (Michael, Matias)
v4 -> v5:
  - Drop "persists across reboot or migration" from both the label's
    descriptive text and the driver requirements; the existing
    no-config-change rule already covers it (Michael)
  - Resolve the matching-vs-normalization contradiction by dropping the
    octet-by-octet comparison sentence, leaving only that the device does
    not normalize or case-fold the label (Michael)
  - Change the over-length handling to say the driver MUST NOT read or
    use label, instead of bounding the read and separately forbidding use
    (Michael)
  - Drop "the driver MUST read exactly label_len octets"; the driver may
    read fewer octets (Michael)
  - Drop the driver's MUST NOT trust/routing/identity decision and MUST
    NOT derive the interface name from label; trust and naming are
    deployment choices outside conformance (Michael)
v5 -> v6:
  - Rewrite "no label -> don't offer the feature" sentence for clarity
    (Matias)
  - Fix padding description: a later appended field is aligned after
    \field{padding}, not after \field{label} (Matias)
  - Convert the bidi/zero-width advisory paragraph to a \begin{note}
    block (Matias)
  - Drop the "MUST NOT offer unless it populates" sentence; it is covered
    by the subsequent device MUST requirements (Matias)
  - Scope the stability rule to "once VIRTIO_NET_F_LABEL has been
    negotiated" by dropping the redundant "stable for the lifetime of
    the device" clause (Matias)
  - Add a device requirement to set \field{padding} to zero, replacing
    the informative sentence that said the same thing (Matias)
 device-types/net/description.tex | 83 ++++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)

diff --git a/device-types/net/description.tex b/device-types/net/description.tex
index 9f85bf4..723ca13 100644
--- a/device-types/net/description.tex
+++ b/device-types/net/description.tex
@@ -146,6 +146,12 @@ \subsection{Feature bits}\label{sec:Device Types / Network Device / Feature bits
  when VIRTIO_NET_F_IPSEC is negotiated. When a device offers IPsec feature, it SHOULD
  also offer the VIRTIO_NET_F_OUT_NET_HEADER feature.
 
+\item[VIRTIO_NET_F_LABEL(71)] The device provides a label for this
+    device instance through the \field{label_len} and \field{label}
+    configuration fields. A driver uses the label to identify which
+    device matches a value it expects. The label is human-readable, and
+    its meaning is defined outside this specification.
+
 \end{description}
 
 \subsubsection{Feature bit requirements}\label{sec:Device Types / Network Device / Feature bits / Feature bit requirements}
@@ -220,9 +226,16 @@ \subsection{Device configuration layout}\label{sec:Device Types / Network Device
         le16 rss_max_indirection_table_length;
         le32 supported_hash_types;
         le32 supported_tunnel_types;
+        le16 label_len;
+        u8 label[VIRTIO_NET_LABEL_MAX];
+        u8 padding[2];
 };
 \end{lstlisting}
 
+\begin{lstlisting}
+#define VIRTIO_NET_LABEL_MAX     64
+\end{lstlisting}
+
 The \field{mac} address field always exists (although it is only
 valid if VIRTIO_NET_F_MAC is set).
 
@@ -276,6 +289,43 @@ \subsection{Device configuration layout}\label{sec:Device Types / Network Device
 Encapsulation types are defined in \ref{sec:Device Types / Network Device / Device Operation / Processing of Incoming Packets /
 Hash calculation for incoming packets / Encapsulation types supported/enabled for inner header hash}.
 
+The following fields, \field{label_len}, \field{label}, and
+\field{padding}, only exist if VIRTIO_NET_F_LABEL is set.
+\field{label_len} and \field{label} together convey a human-readable
+label that identifies this device instance, which a driver matches
+against a value it expects.
+
+\field{label_len} specifies the length, in octets, of the label
+value, between 1 and VIRTIO_NET_LABEL_MAX inclusive. A device that has
+no label does not offer VIRTIO_NET_F_LABEL; an empty label is not
+permitted.
+
+\field{label} contains the label value as exactly \field{label_len}
+octets of well-formed UTF-8 text. The value is length-delimited and
+is not NUL-terminated; octets of \field{label} beyond \field{label_len}
+are unused and have no meaning. The remaining octets of the
+VIRTIO_NET_LABEL_MAX-octet buffer are reserved.
+
+\field{padding} has no meaning and is reserved for future use. It
+keeps a field appended after \field{padding} 64-bit aligned.
+
+The specification defines no semantics for the label: it does not
+name a network, identify a tenant, or establish trust, and the device
+does not guarantee that it is unique. Two device instances can present
+identical labels, whether in the same guest or in different guests.
+
+The device does not normalize or case-fold \field{label}. A driver
+that requires Unicode normalization or case-insensitive matching
+performs it itself.
+
+\begin{note}
+The value can contain bidirectional or zero-width characters, which
+are legitimate in many scripts. The device does not emit control or
+separator characters, but a driver that displays the label can render
+it in isolation so that any bidirectional characters cannot reorder
+surrounding text.
+\end{note}
+
 \devicenormative{\subsubsection}{Device configuration layout}{Device Types / Network Device / Device configuration layout}
 
 The device MUST set \field{max_virtqueue_pairs} to between 1 and 0x8000 inclusive,
@@ -326,6 +376,26 @@ \subsection{Device configuration layout}\label{sec:Device Types / Network Device
 The device SHOULD NOT offer VIRTIO_NET_F_CTRL_RX_EXTRA if it
 does not offer VIRTIO_NET_F_CTRL_VQ.
 
+If it offers VIRTIO_NET_F_LABEL, the device MUST set \field{label_len}
+to between 1 and VIRTIO_NET_LABEL_MAX inclusive.
+
+If it offers VIRTIO_NET_F_LABEL, the device MUST set the first
+\field{label_len} octets of \field{label} to well-formed UTF-8.
+
+If it offers VIRTIO_NET_F_LABEL, the device MUST NOT include in the
+first \field{label_len} octets of \field{label} any of the following:
+the NUL character (U+0000); any C0 control character (U+0000 to
+U+001F); the DEL character (U+007F) or any C1 control character
+(U+0080 to U+009F); the line separator (U+2028); or the paragraph
+separator (U+2029).
+
+If it offers VIRTIO_NET_F_LABEL, the device MUST set \field{padding}
+to zero.
+
+The device MUST NOT modify \field{label_len} or \field{label} once
+VIRTIO_NET_F_LABEL has been negotiated, and MUST NOT signal a
+configuration change for these fields.
+
 \drivernormative{\subsubsection}{Device configuration layout}{Device Types / Network Device / Device configuration layout}
 
 The driver MUST NOT write to any of the device configuration fields.
@@ -367,6 +437,19 @@ \subsection{Device configuration layout}\label{sec:Device Types / Network Device
 A driver SHOULD NOT negotiate VIRTIO_NET_F_CTRL_RX_EXTRA if it
 does not negotiate VIRTIO_NET_F_CTRL_VQ.
 
+The driver MUST NOT read \field{label_len} or \field{label} unless
+VIRTIO_NET_F_LABEL has been negotiated.
+
+If the driver negotiates VIRTIO_NET_F_LABEL, it MUST read
+\field{label_len} before reading \field{label}. A compliant device
+sets \field{label_len} within range, so a \field{label_len} greater
+than VIRTIO_NET_LABEL_MAX indicates a device error: the driver MUST NOT
+read or use \field{label}, and SHOULD set the FAILED
+\field{device status} bit (see
+\ref{sec:Basic Facilities of a Virtio Device / Device Status Field}).
+
+The driver MUST NOT assume that \field{label} is unique.
+
 \subsubsection{Legacy Interface: Device configuration layout}\label{sec:Device Types / Network Device / Device configuration layout / Legacy Interface: Device configuration layout}
 \label{sec:Device Types / Block Device / Feature bits / Device configuration layout / Legacy Interface: Device configuration layout}
 When using the legacy interface, transitional devices and drivers
-- 
2.34.1

