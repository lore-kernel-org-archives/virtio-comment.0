Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798668516;
	b=2PWdce7Xjda/OwZEf+FyOX8lYHZk9pTp029yIsyiA3wzYeAFJzyJrIy1T622jtj5AcOJ
	 KHXzF5BvFGb/EtjR6EvoLwQkK31AotH3LONKZB/8+DA7VjCI7Utj6zuC3eTBlhCSIdN6v
	 ctee4q/Iu8w/qQDd8vAglULs6WcxkDXZDKQvN7vqY+PLiQcKUU89WXFYjMeteC8O1p1OF
	 Kfp1vmrPDzyJQZG4JrCcxFmgluqYCFDqOvakY1yaxgMn/GEyMHbdi6xF+XYP8PdEfE61j
	 8Km6gk5i/qOA+SKght3hMfhc5oV1pT/x8oh3wEkcRD6MBjoMOrHbhPU90/O6SJjVZfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668516;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=JmrAOFc4Ij4wmnGFQKHMxK5qH8AZ24UFdtJMrsBcoWU=;
	b=WB2ivsixpvnmrHrebOY4CCkwmUWFjEoRvRF3q3WJFVl7l0GSQWPcUu8pNeUWXzQBlKCg
	 NxkuxB6hTELJDitaNuBMMUA4iNgtMhX/l/UwPZ/qnZEH0stCmE58lUtM97XBTQhKjzalN
	 Posl83OQuNP6HDgJQBWFxX+NP1zgUZ3hnTezXKHLbZWr7QFlmTaXLIkU05z6cUzQwv8+n
	 eDYrIw6lko9uh0JBWanXfhbo8kCE5ywWL3eH7gsxZPeMn0rsatKyO+IQAkoDFfwMyt9om
	 ipW/7aNaMoVvYgNzDAcQfgR1Qg3sY6F+xO+IBXcs1C2d9NWzFINsKpxXjbastZCj3Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=E3nmHGFZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.66
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011066.outbound.protection.outlook.com [40.93.194.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF838606A31F
	for <virtio-comment@lists.linux.dev>; Wed, 30 Dec 2026 22:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF838606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=E3nmHGFZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YHVK4xCz3d41iWfrelCRqET3olleTP7tF/iKg1SPJfldBhYz3cR+UI3Y9ZpQHGG9Vw4ChQA+oVqGT8wldPl7MWGJqJpjByggHn6QMsGmM5VMZl2xIuY/pB/L7RB0EQdAf2if8VucxRIiaZrvhjIv3no97U5ttUVxcau87CkDbKyOv7+AENfX1NyaDF0azWahaSr0Okw0pD12FG1/n3Sqxg1uvtxGo1ZSmnqXQ+2AVXfdZ8UA6ZoFLhMHHak4v8wV3R8taUKrt7NwaszJZpbxnESjwe1Smn25sKI2r+xsLpaBZ4Q06PNHkpHawuXvDVTQF2Ok/XztiGsj7PmryojY4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JmrAOFc4Ij4wmnGFQKHMxK5qH8AZ24UFdtJMrsBcoWU=;
 b=F0lnsI6szb6JrE09rzg5YCEBRhup7fMtJqokuZccEZpi8aRtyrt3fLLwUN2S7kyqv+Y+FG0KMlFhYyVL2Cb1UH2lhhBCrN5ZcHF0oU3bwHV2PnTZUKwiBgLignhCbFZ/HHwqp6Sc+UTJHlerpZG7Vz2O7p/6mqaDyxZGq9eNOU1BN2kHwf2k9LyWhXeG9TCwVWG0M2b1nzvnC9gmzGETABnPDFCIuQUpyzB0KTDcnxVRkN5443pdzw9/jQCBX1EnnLr03eT0vXkbFHcBg6YXZJXAiUqul26HciZmEQB5FaSg2MGqYKFAc4C9NyNKr3Ud3WTKYXVGmjNuM62wXO0sPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=redhat.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JmrAOFc4Ij4wmnGFQKHMxK5qH8AZ24UFdtJMrsBcoWU=;
 b=E3nmHGFZ7ygZmNcP4uaSCZO8pDSx1CYWO9TPOL5QXLzqtdE0r8Z/nTkO20MiLAYSVjRR4vMuvp9sDMvOtAvhic1BRMUc3vDkf6X2rl7EMGr2YZhptPnpyh4GqSPV8WWQ9emS+pY4EO4/wu4LDj8zUhHgnUQv6d3/uluqB1baFNQ=
Received: from CH2PR19CA0029.namprd19.prod.outlook.com (2603:10b6:610:4d::39)
 by DS0PR12MB6655.namprd12.prod.outlook.com (2603:10b6:8:d0::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 22:08:30 +0000
Received: from CH3PEPF0002457A.namprd04.prod.outlook.com
 (2603:10b6:610:4d:cafe::4e) by CH2PR19CA0029.outlook.office365.com
 (2603:10b6:610:4d::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 22:08:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH3PEPF0002457A.mail.protection.outlook.com (10.167.252.20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 22:08:28 +0000
Received: from AUSALIEM01.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 30 Dec
 2026 16:08:27 -0600
From: Amanda Liem <Amanda.Liem@amd.com>
To: <mvaralar@redhat.com>
CC: <virtio-comment@lists.linux.dev>, <mst@redhat.com>, <parav@nvidia.com>,
	<Nathaniel.McCallum@amd.com>, <Amanda.Liem@amd.com>
Subject: Re: [PATCH v5] virtio-net: Add VIRTIO_NET_F_LABEL for a per-instance label
Date: Wed, 30 Dec 2026 16:08:09 -0600
Message-ID: <20261230220809.10521-1-Amanda.Liem@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axwpdOMpU9n19q7y@redhat.com>
References: <20261201050726.6049-1-Amanda.Liem@amd.com> <axwpdOMpU9n19q7y@redhat.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457A:EE_|DS0PR12MB6655:EE_
X-MS-Office365-Filtering-Correlation-Id: d9cc849b-4ca2-4c4c-41cf-08df66c16f2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|82310400026|23010399003|36860700016|1800799024|11063799006|4143699003|56012099006|22082099003|18002099003|261026121527099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	GatrRXLcCTcpn70mNU7v1sHBks3ELTFGaL6X/HDjf1WPTyX2KbPutcSfiW0kXKZl6qgUIaVvw9++Xjuh5/C589QE4O1t2ZtTVDqVJZLQObYk+QKXCKrRi1yk5qFzGqIE64JlLjWm7BHWyra/N3GM/QrtwkAsFdk2KjzUA0zD5OpDBsHOoMA4v2PVQCyASLo6oL0ACzwZO4k7BtbWF53n2MIrX/A8cl9hwVhK2BOf1Pqym0Ctd+wiZBrfWUc53zxapiOmlSQCllREPAZxxIIiRLGrvFVJejz8HfDXplhOCD64mph3Q3L1qwSDfZRTHis4rvP5K/hH6s4nNtiDdGiebQDq9/Bpz1BZvH9HH8sQjZ6cP7XZukKSec5RrheFo9XtP3sk1kCHeujkF+H00DWZfNVZ8CjZZCGVBuL6ycx8xaU9gij5pG6YuG1/7zafGSwGejg6D5MxlFycaSGTcGe4+9sCxBNvL2IM81kraVCtyiGDm35awPYI5jXbx9RP/Iwl6QYqc+nCcxMJ+cgCOfEBfsCxRoqKguy88W9yP/ux5AaMZ1MGwV22uNG/0qJPVug7NNeiKdJ00ruai3cHW09YyqRfH5elLk/hjn3jZQqpqDkaBeUKvor/BpXw4Pd5sDiWfLgOW6yJnApOsUIPa+bdLofuYdjnA8Wbqrb3+cRJgPwHMn2uAXmL0IxN5rX+ZgMZdnmFRQhxdkO0eLY6C6/LRA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(82310400026)(23010399003)(36860700016)(1800799024)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(261026121527099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	SKl00bHzx64xIx5hx1XuW64G+9TZi60las1qyEegi7K2Ouc2I2b8UAb3RTvugj3qL1dtXmBHQnaEt5vowkQRcpJUU4lDKwGWlo0TfbeCAYvH75Hdsij9Mq5ZHD/lQqgjghZYBBWjpMGMgvr3ajnbCbkHatjBqiQXhfpN85EVHVAI37/xME0GH1VHY06wCdJqSR4xdvB2F/tXk2NTsTe1HQbeYTC9GCkAEALcrOlm4N/7BetoFBvjItTSK8iS5KhR+PCwBIfZkrHiMAL15Jp0VUvBkZQ3LNgziKSXGHSfjRaA3IVN+aRnh3QSqRn5430ydubXEiElSzmd0THsL83uWxeHkNR7RV5Kd9DiYZgzQZlOW1nHR8X7J0Rs85KA32yf+BIYKpZdEDgpeGCOTHTv7/DOGxFSMnby76o0bHN+wCzjGmiUoT35qga5klNLyATc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 22:08:28.9572
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d9cc849b-4ca2-4c4c-41cf-08df66c16f2d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH3PEPF0002457A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6655

On Thu, Dec 11, 2026, Matias Ezequiel Vara Larsen <mvaralar@redhat.com> wro=
te:=0D
=0D
> I think this sentence can be rewritten as:=0D
> `A device that has no label does not offer VIRTIO_NET_F_LABEL; an empty=0D
> label is not permitted`.=0D
=0D
Good point. I'll use your wording in v6.=0D
=0D
> Do we require a normative statement like `The device MUST set=0D
> \field{padding} to zero`? Also, the aligned field would be after padding=
=0D
> not after label, right?=0D
=0D
Good catch on both - the aligned field follows \field{padding}, not=0D
\field{label}, and I will fix that and add the MUST, dropping the=0D
informative sentence it replaces.=0D
=0D
> Nit: Can this be a note?=0D
=0D
Yes, fixed in v6.=0D
=0D
> I wonder if this requirement is not redundant.=0D
=0D
Agreed, I will drop it.=0D
=0D
> Nit: value is `stable` after VIRTIO_NET_F_LABEL has been negotiated so=0D
> maybe `lifetime of the device` scope is too large.=0D
=0D
Agreed. I will narrow it to "once VIRTIO_NET_F_LABEL has been negotiated".=
=0D
=0D
Thanks for the review - will send v6 shortly.=0D
=0D
Amanda=0D
