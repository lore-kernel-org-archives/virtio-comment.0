Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216768;
	b=mzVjES70no7HuNJLEytQJif7bOV1CcB6npwctJwvwkRjSDfuvVLXZGYpWTk/POQ3bKe+
	 9C15LW+UmydvLah3aw/jE1yCSNQccNyVLZ4VNwn4UuY2wdCAhvrYhSXy2Dvv+xgc89N/y
	 dPnmJb+UhTVk8eUhigL0oMmAv+lVZWndZEQSGfBoQUzm5XfGgqskqt3DG4XkvlADH5K1o
	 EvJkgIfpRqTovWzQaEju6uiBSq1F2tQ72HM3nNkgSZpaj7oxW+2vvcmLIw9aare4as3e5
	 2jbkj+qNISrxJkuFlbiWX6tX2oKZDl4rDDPzspLo1cubporAB1BnOF5YJL6GQLSq/lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216768;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=uqGcRJsDStKrCwAR/wN8sDbljVTyjTPl6eVSpKymFwQ=;
	b=yYgC8hJPO7HwLKHzoqeMiaeR6rzGxkOO7wNlzmCzOsfRBOilrzABRugnHhjhKBwhALSI
	 IP1xK/vpZuPTAb4/H9wnGMYQwEGjp24E8Anv7hsrmnnjsdedcdQ4bG4gsp8Qwvo3ofbQ0
	 KE6Txm7oZdOTF9klx4F/tlmGG5sRCb6Mcj0xlPJ+lq7B8YS+ZOOS7cOycjZwI6eTTnMKe
	 TuLijds9iRbtNSLqj0PiGTuLpsDjpHaLWbJ3UrNx67Etlb7CpRcA2T1fSVOOT19Nk5oRW
	 zjFRZK1ASlhC8SnbZ5qz/JRBhWdXlZGc0AvcCOTsub9HQQeXSY6fXhnxn3fnvkaUkVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SIE5+6+6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.57
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011057.outbound.protection.outlook.com [52.101.57.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5486606A327
	for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 02:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5486606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SIE5+6+6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kUL59gjX12hLEaz/3XTXod/m1Cj87qKiisfOQVNrQhiq4wqFiE6Ic3a/1YX/yv5TyQnRS4cQ6XcN/Qg4hGsDDT9OD3brCYsJyzxk5y86fD2CYTp3jzAzPkVksHBdZV+MrkIVkpPwxfytQOImP7BqnerJawu4R3EpXE4on+JNFQtTwrdUE7585UeuMiAO7lUIbpx9RLZ5tpgNB+m3e+CkFwNcWgtboJ3rWW9QQQ+0vHSV+V1oOXiZum5X5LkC3fcWCsBMe9ykixLsfTyZQtQLN0UahwPYHKYwYGVlJE4q1MUw8OEUB9DaC9d73F2XqfsWjxSOWti+I/4BfC+LMbDAqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uqGcRJsDStKrCwAR/wN8sDbljVTyjTPl6eVSpKymFwQ=;
 b=YrpjzcFM0Eb/IzXr+Ng78ZxYkHE3qHqDdJGMb0fONVDAxp/TDxHX3cvgqok8MRzYu3fV+PUTWl0fg7k1oz0KkZXLy7tgmfN1Kcy4I98AJE938m/KuIsbApDyWR0cMMMn7rMKnIEqGXKwOBHv3VSf87ADCpoem5xnAj0HE/Sxp5/Fuyq/iD/e6BnZiIEkhlGRwzQqgDYRMhay7zk+tNRI7SRmdvoNxrg+HJciWDroSg6YOfsOCQyeK/100f1SE8HkmL7/tu4ipLAnl7rj1KPCjTiPF3UlHjCWCbAEekKP5jiG6W1txhn/i1k8NONACJp2OgxmXhwaZRsqcBe4iSu0NA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uqGcRJsDStKrCwAR/wN8sDbljVTyjTPl6eVSpKymFwQ=;
 b=SIE5+6+6KVpQZq20riDVKrFhFN9WLpTZkIhHDzYOEtCcse5ENuR5w+fp3ANCXqzMiJ0CyZ5xO80fRe5ldWT+BlN0hkHFuz29PTl9Lhmui2bcCw4twJ/o58SF1uR50LbvOPLhNErmh+kgrM7QH37cDZOCTY6hcMpHPx0yD3qrcQJDJjDqm1FgypqvtnDPRn8Zisk8MbKayl8qra6a3Wm+qN9sbAiPhr7yBt0rUfFkFZYa8PCJOQJqlCof56QSiYragGkIjQx7cDc9xnVvJMxgHgHlMHdG0oepKTTNfQTub+AGQ4XgEqxYd5fKrkq9wifAGhphE+I9eVu56Hp5kqJ9uQ==
Received: from SJ0PR12MB6806.namprd12.prod.outlook.com (2603:10b6:a03:478::7)
 by DM6PR12MB4449.namprd12.prod.outlook.com (2603:10b6:5:2a5::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 02:52:43 +0000
Received: from SJ0PR12MB6806.namprd12.prod.outlook.com
 ([fe80::3981:4d43:82f5:adf6]) by SJ0PR12MB6806.namprd12.prod.outlook.com
 ([fe80::3981:4d43:82f5:adf6%3]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 02:52:43 +0000
From: Parav Pandit <parav@nvidia.com>
To: Joe Hattori <hattorij@google.com>, "virtio-comment@lists.linux.dev"
	<virtio-comment@lists.linux.dev>
CC: "keiichiw@google.com" <keiichiw@google.com>
Subject: RE: [PATCH v2] virtqueue: require a driver memory barrier before
 reading used buffers
Thread-Topic: [PATCH v2] virtqueue: require a driver memory barrier before
 reading used buffers
Thread-Index: AQHdiUNb3FVsOkv+mkOWP3K7Yyw/3rdb2bNw
Date: Mon, 14 Dec 2026 02:52:43 +0000
Message-ID:
 <SJ0PR12MB6806D6FD3A3B3CACB8000232DC502@SJ0PR12MB6806.namprd12.prod.outlook.com>
References: <20261211074338.395732-1-hattorij@google.com>
In-Reply-To: <20261211074338.395732-1-hattorij@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR12MB6806:EE_|DM6PR12MB4449:EE_
x-ms-office365-filtering-correlation-id: 3e74c321-fb17-4229-ac8a-08df598d538c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261022105027099003|261026140227099003|6133799003|11063799006;
x-microsoft-antispam-message-info:
 Bem8R8HktI00J2vMzHdjSKu/ZRTXF5J07sqP53ZN8A5QgKG7qNrQXiQtR8QOMVs9tsntESTjolLgnnZddasUP2JOjOlIicP/CX4TuZCdZ4nrAH//o3INFf8bmO/uMpQP5YZkaN1MNeecggbaXrDaVJmXLOmEd5GXGu63K7sVJZ9KDc6NMtsbRnSM1GqfEAEPJ46kzU5zi0N08MSV+W8M0FXA8HaoWG5zt0+JxcIMnHKWdLx7VHCMBpISb/m4eOj8h6i9MNzYt3mA2NN3jBrparnqoPOBPLoS/cpI4cGvGxUFgEf+31nLQi/hhGLYW/FCZ9zjIC6xgtoXUQmwqz9xpOFI2icWd7s1bTd2d35U/utRzi0LN+7lXEnMuwAv7aHl4TQKCwNzQkty41wtAbqoisKWg8hKtfThneQZWNanwvl/RDlnEnK1/k3X8ICzd4L+ip3uvmsQoQchbTZZEYLZX51SI9LAtrL6LX6anQI44swZf+BU1rpk1CQLlWamYpHVpEt44ZOelDrj+e/D/ETBokVMlJZBqkImJqAVUb0k8P0jwSgtCFeVGvZ906YaD8Ndp8fYVVyg0+PCVUj+xgo4tQ5qEdNbZuuqFek5FjE94+J1TYIejVsS5MS0iWE+jhl+7fb70R3EP/2oF+UAqhEJRrEVSj6a0UJp5P5CSlsF7D+vBxerOz5bdbuY6oi9OTSQ2lyKWDXV1TWdfG14SwHNK6szmhe/AgOFvfZnZhM/hhA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR12MB6806.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261022105027099003)(261026140227099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?GogDfWRbtzxq5q+kpU+ZuncZvGfB1JyKPjD+3ub3FZyzbD40rCQF8CRSbDxp?=
 =?us-ascii?Q?tIFRN6wyPy2aDCPqWa8vh1wXiTyntQi2HX/scQWlDj9+oBzDLG2Wra7+kojN?=
 =?us-ascii?Q?+oWYMsEQiSQBYBBJd/NXs3PmTb05joVqclfbftP5VPqNkzva6UFhSF4xsygZ?=
 =?us-ascii?Q?uy1xMZlWWZkN3UnOeLLuGODU9jShbNxwFoP/dCiw8VSiTx9fB5qmPS2B0bQy?=
 =?us-ascii?Q?Yl4FIz2Tn+mRU9hbRaEyXEGLbe/QINSYZSuQJF1osFCMSrnDQ2pp/lp7Wpqu?=
 =?us-ascii?Q?JGjtyzljFijBiC1Zk80RHNjNHZsmzsO+QRMyFjyXnX31pZehn5tL7gIsQMX/?=
 =?us-ascii?Q?GwME6PfhwSzi2iGHnXPVbJy+OXgzfD3PK+QiQUZpmJ5cxoZK68PF+F63iunl?=
 =?us-ascii?Q?yPecGlyXKTC0sl8fFiVsEFLFW33/W0rdxrVEfnKcJJz849bx3lw8kG5x0v4i?=
 =?us-ascii?Q?EFrUAY+Zu6TUDFsEJMPPSVXXN2KHAlxxJ/gAxMPgPfEv73REH2u3G9cH+gy+?=
 =?us-ascii?Q?yYXpiD4gmux4Vx1Yvhb4vs1rq2EbuB788zEsP/nZjsrjQPbOhNNojWNdYVUR?=
 =?us-ascii?Q?Be5tOo2Nkis3p3iy8dqBxhEVX5NvEzvIqdanx/0I+zu81QGIVa1hVFF9B/HQ?=
 =?us-ascii?Q?XKdP62uVQYhfN1zRpFikMhmZNAEZ9csg3y6WLXvOu2M/s6qNdesOwQnWq/+x?=
 =?us-ascii?Q?kDbfpVKBedupRGN1NwYnFYEThLnAn6w2tURK75vESS2oPixbcEEOVZysXlC8?=
 =?us-ascii?Q?0UbwWZepPnsP0TewQMH57pzdHAlCsH2BuTMD4i1fVMjZYXQFVjUI2X9Jroc7?=
 =?us-ascii?Q?mXxbGVfcbyb550dFUvd67mq7v3B0H92jHi/e1zsWccLqzAl7ggyn7J6Wdfvc?=
 =?us-ascii?Q?BTMwIpDkSKGUOgN/VcbQNoSec5Th1mF5eHWr6ng4oI2+bCq+8AaQqJmKY6AP?=
 =?us-ascii?Q?3ib2yUl2WaOmDUHpe+XiEmiUSAfOBVSXBNIn3YXSP7wbFdaSlaHs9fS4bYTV?=
 =?us-ascii?Q?Ct/sWE2eeV4mIlS7QuFMAfdMhkijZUEZxjtQ1xps1CdbXD4aeAAdW7gt0ucJ?=
 =?us-ascii?Q?ovsc3UX4ExoG+hU2GHP1Rj5OogDIfpV6v599q27ZzfEtcQ5SSkktzYHTsKwg?=
 =?us-ascii?Q?7Wy3dQvVeArnVxxVo1TUtblwBRsOWy84oSTDWyiqUlif7j/MVO+fLdi8Wuie?=
 =?us-ascii?Q?Mb55dQcWhb/nqz5hCAzUlCMpt62OnWkynGaWJLGZX2VcIcr8RUNKe6mNQksf?=
 =?us-ascii?Q?nJLRL7porL3PHQTHDJtxxsqV+Auv5LNJgsjO70A32ac0W4MMfg7hg+/UwGP6?=
 =?us-ascii?Q?9psoe3NOsff+lLRa5oHQk4MeFEF55WJNhqr0+xwemdVFV0V5V1TyZjVTb0NZ?=
 =?us-ascii?Q?UOkPrulTjLD1WU1J13s4luWwqTkRAE9xXcjWsL47GU0R0N/1Azpq270gBp0n?=
 =?us-ascii?Q?iTMOoWXYRCakF3yMCWzmBl/ktVvwFVIM418HuJFxS6lkA35DZe+P3KAwpnWo?=
 =?us-ascii?Q?xJb0kNGJH8aLE2sxNT3KbRg6SyJJAypKYnAWDHmKydCeW+JnYiDb3O0lyrZQ?=
 =?us-ascii?Q?JA98EO+aGG1obDGh4sdzr233UHo8MPrQjXsD8wJ+l4Cfj6nU3Xv9MzpY4DcA?=
 =?us-ascii?Q?e/UwU5HQTcGysrQe1/CdJQLyvcB/cIx5LHpOrL2dBrn2pHlsgp+nNYSgaS74?=
 =?us-ascii?Q?2xRmjLoNF25aKAtK2fLX6n+O792p2h3vSq00mrwfnGc8TQ3F?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB6806.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e74c321-fb17-4229-ac8a-08df598d538c
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 02:52:43.6721
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wG7loUTzpVDJpnwyBG+haZRlQqR/FmG9JC0NpxWoSMI0ervJu9vk4SnYZhnBFlCpGQMvDa2WdXVWpoFTobYcXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4449



> From: Joe Hattori <hattorij@google.com>
> Sent: 11 December 2026 01:14 PM
>=20
> The spec requires driver memory barriers when making buffers available,
> but not when receiving used buffers. Without a barrier after reading the
> used idx (split) or the flags of a used descriptor (packed), the driver
> can read a stale used entry or stale buffer contents.
>=20
> Add this requirement for both ring layouts, and add the missing rmb() to
> the split example, matching read_memory_barrier() in the packed example.
>=20
> Signed-off-by: Joe Hattori <hattorij@google.com>
> ---
> v1 -> v2:
> - Clarify in packed-ring.tex that the device updated flags, per Parav.
>=20
>  conformance.tex | 1 +
>  packed-ring.tex | 6 ++++++
>  split-ring.tex  | 6 ++++++
>  3 files changed, 13 insertions(+)
>=20
> diff --git a/conformance.tex b/conformance.tex
> index 9af31e2..d10d093 100644
> --- a/conformance.tex
> +++ b/conformance.tex
> @@ -101,6 +101,7 @@ \section{Conformance Targets}\label{sec:Conformance /=
 Conformance Targets}
>  \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packed =
Virtqueues / The Virtqueue Descriptor Table / Indirect Descriptors}
>  \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packed =
Virtqueues / Supplying Buffers to The Device / Updating flags}
>  \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packed =
Virtqueues / Supplying Buffers to The Device / Sending Available
> Buffer Notifications}
> +\item \ref{drivernormative:Basic Facilities of a Virtio Device / Packed =
Virtqueues / Receiving Used Buffers From The Device}
>  \item \ref{drivernormative:General Initialization And Device Operation /=
 Device Initialization}
>  \item \ref{drivernormative:General Initialization And Device Operation /=
 Device Cleanup}
>  \item \ref{drivernormative:Reserved Feature Bits}
> diff --git a/packed-ring.tex b/packed-ring.tex
> index 3ee55a1..0579724 100644
> --- a/packed-ring.tex
> +++ b/packed-ring.tex
> @@ -729,3 +729,9 @@ \subsection{Receiving Used Buffers From The Device}\l=
abel{sec:Basic Facilities o
>          process_buffer(d);
>  }
>  \end{lstlisting}
> +
> +\drivernormative{\subsubsection}{Receiving Used Buffers From The Device}=
{Basic Facilities of a Virtio Device / Packed Virtqueues /
> Receiving Used Buffers From The Device}
> +The driver MUST perform a suitable memory barrier after reading
> +\field{flags} of a used descriptor and before reading its \field{id}
> +or \field{len} or the buffers it refers to, to ensure it sees the
> +data the device wrote before the device wrote \field{flags}.
> diff --git a/split-ring.tex b/split-ring.tex
> index de94038..27a1c9b 100644
> --- a/split-ring.tex
> +++ b/split-ring.tex
> @@ -473,6 +473,11 @@ \subsubsection{Legacy Interface: The Virtqueue Used
>  The driver MUST NOT make assumptions about data in device-writable buffe=
rs
>  beyond the first \field{len} bytes, and SHOULD ignore this data.
>=20
> +The driver MUST perform a suitable memory barrier after reading the used
> +\field{idx} and before reading the used ring entries or the buffers they
> +refer to, to ensure it sees the data the device wrote before updating
> +the used \field{idx}.
> +
>  \subsection{In-order use of descriptors}
>  \label{sec:Basic Facilities of a Virtio Device / Virtqueues / In-order u=
se of descriptors}
>=20
> @@ -728,6 +733,7 @@ \subsection{Receiving Used Buffers From The Device}\l=
abel{sec:Basic Facilities o
>                  virtq_disable_used_buffer_notifications(vq);
>          }
>=20
> +        rmb();
>          struct virtq_used_elem *e =3D virtq.used->ring[vq->last_seen_use=
d%vsz];
>          process_buffer(e);
>          vq->last_seen_used++;
> --
> 2.56.1.987.g2ec0ab4260-goog

Reviewed-by: Parav Pandit <parav@nvidia.com>
