Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=18.199.210.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797252042;
	b=EpoUyXntNVxpBqC4z9GXV0RALLuQ0rdjEg5hfzXat+Qum9wM7kDsK8aDUFkRxtAYUGdi
	 PM4NKhytyLR2YWmEm1h8Jl+FYtGi42kAyfI3MC1aikmRMNcpMhzITc0nihdvA2pqxmUX6
	 kNCC09sVH2vHGAcrlpjUxWua5G323OJQJG/mhu/PEL9E4OIk3KKgKYE/57wGnd9AbKkNz
	 NEbmoXYJSsqX6NonFMUpSI/Ig1IV+GOwXCY1wact+EK44GkqW5gt4GlG/ACDW+iT6PZGw
	 jdOMrmpFVTJl/5XuB1KOcE4VcEJZg1RtvY4dL+CedQDFrQxoRSMxHlCKnDdjIDhr7bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252042;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=C5PNXx/qSCCdlC3V5h+786+gqga0IuoqWSlR3HquhI4=;
	b=QDD3F7oHqbWP6SivxLSMxI/zmG9smjCgLFKIOpzWrSOwneRO25up1fAEq5kUdhEOFvTP
	 9Za8TnSJPZiOTb01bKWVNN9VSst2Ze9EPrJb/+2ct2sgWhPe0kIYm363LRgyTpAny0RwQ
	 JKJdEIJ8MwvEofI90lra9ktzY5RvQ3ym4y1zcf9zzY2ZoYDtxbSqJwsH0EZJNlL8lU8fM
	 h9LlDv7uxZJSWgd5ImvxACn0DxjX/+jlUs9LpxsJV2moQHv2SNloIQO1wj+Dk/q0aDRGP
	 YiHs+afQ8NQasPyulW7iGhd31esOTK5Dys09tRIODpU609VRMb8cNAxIm7koi/cw2Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b="jj4VUp+/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=18.199.210.3
Received: from fra-out-014.esa.eu-central-1.outbound.mail-perimeter.amazon.com (fra-out-014.esa.eu-central-1.outbound.mail-perimeter.amazon.com [18.199.210.3])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D19C606A329
	for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 12:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D19C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=jj4VUp+/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797252041; x=1828788041;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=C5PNXx/qSCCdlC3V5h+786+gqga0IuoqWSlR3HquhI4=;
  b=jj4VUp+/2W6TsMmoFAL9rCgf5nJZlkBv0WVB0Fhn6aEw8ODGKLwj+NgW
   GVyLWshbMyCqxL3jVpJGVwLCs6IL/gWgTq8o3bZd/2kZCqdZMQtKHJZ6Z
   Q2FLjDkNCei33ZbpW+WUoxxf+d/lP5VZZA2CpcgJHavP2X/pSAKwl6wZo
   ymRxNu9orHOdSR4qBE6NT9M+dXeAN+CEHz1vKQUuS8CYK0VdiAj4KvL0u
   9Mm6wGGZScalHywY/L6hqnQUQVotW+WVbACF/fG5jjdi3AcLSDYqC+OES
   3IIZiwxjjb3I8xrsteMAhio//QgnpiQ9Zzrljd5mPKB962Ayf5/Q8jDra
   A==;
X-CSE-ConnectionGUID: X9ZIKMLwSLC496710dkOQw==
X-CSE-MsgGUID: 082MvAcITVekbBtUaPSy9g==
X-IronPort-AV: E=Sophos;i="6.29,100,1794873600"; 
   d="scan'208";a="24516127"
Received: from ip-10-6-11-83.eu-central-1.compute.internal (HELO smtpout.naws.eu-central-1.prod.farcaster.email.amazon.dev) ([10.6.11.83])
  by internal-fra-out-014.esa.eu-central-1.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 12:40:30 +0000
Received: from EX19MTAEUB001.ant.amazon.com [54.240.197.234:19847]
 by smtpin.naws.eu-central-1.prod.farcaster.email.amazon.dev [10.0.19.202:2525] with esmtp (Farcaster)
 id d6dd9144-82f5-49f6-8a86-b30924b49a68; Mon, 14 Dec 2026 12:40:30 +0000 (UTC)
X-Farcaster-Flow-ID: d6dd9144-82f5-49f6-8a86-b30924b49a68
Received: from EX19EXOEUC001.ant.amazon.com (10.252.51.133) by
 EX19MTAEUB001.ant.amazon.com (10.252.51.28) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 14 Dec 2026 12:40:29 +0000
Received: from EX19EXOEUC002.ant.amazon.com (10.252.51.145) by
 EX19EXOEUC001.ant.amazon.com (10.252.51.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 14 Dec 2026 12:40:29 +0000
Received: from FR5P281CU006.outbound.protection.outlook.com (10.252.51.199) by
 EX19EXOEUC002.ant.amazon.com (10.252.51.145) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Mon, 14 Dec 2026 12:40:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yuJYTjMcWf6F7ygASNq18o9o7wV3IqoMCi0xWWv5aeTi67AwOzP7Gk3Yreh0GodKoxBahZzQz3gB7afdA75n9qudbGQRp45CPGMmlLDhjrrY88axYIoPL4CFkoCAdDBYZmslB8CavIZNTY1GuwA4qD93dhkCEmEVh0d6/pwSo0vzkY2a5aRzmw7qA183i1kIylwfiyNUUynusAm2CLE9Li016NiGXN6cUXXhM0TOnetrCuIp8vMoANnMGmXD7kpHU8EXZVwrrcnepfXlc2o0YZ1ZSmgqpVzBnNSEimyLROsnoyAVPp/r60e+5mguVKurQQSmRLenNznoD3cEylk4qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C5PNXx/qSCCdlC3V5h+786+gqga0IuoqWSlR3HquhI4=;
 b=kOIxh/H9hU4FVNQoF4p81w+XjJEPgclVEsWYrumtLjxKbIrkyAK+qQr2+WN3G7YIoLtgw3D0CzhOI27OyowCKVTETTnuPlwj55UirY6ez88PpBt6Px/pcvAGckdeCNqLusHLZ85VmjN9BEarhjC4hVbUBzqvm1yzDDqGNiuJqXvquWkXx32ppnJKZgv+BzC9i1bCnFX13lsZmxxK03DlYXtBNVyR1j+ZYUVtC7N0DEAnNteyCt4C0s9OwdomxkIN58XfnS3mdLleoqJqrlJpV07E3DYlNO1yUPyx2NNWTutYkwLcTbWIeZwJdb//3WenHbCy915zxUs0SFYco35ZmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.de; dmarc=pass action=none header.from=amazon.de;
 dkim=pass header.d=amazon.de; arc=none
Received: from FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:20d::13) by FRSP281MB6130.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1df::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 12:40:22 +0000
Received: from FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 ([fe80::7b1c:7a5d:c405:6c4d]) by FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 ([fe80::7b1c:7a5d:c405:6c4d%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 12:40:22 +0000
From: "Graf (AWS), Alexander" <graf@amazon.de>
To: "Michael S. Tsirkin" <mst@redhat.com>, Val Packett
	<val@invisiblethingslab.com>
CC: "Wise, Jasper" <jaspwise@amazon.co.uk>, "virtio-comment@lists.linux.dev"
	<virtio-comment@lists.linux.dev>, Jason Wang <jasowangio@gmail.com>, "Stefan
 Hajnoczi" <stefanha@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, "Matias
 Ezequiel Vara Larsen" <mvaralar@redhat.com>, Parav Pandit <parav@nvidia.com>,
	"nh-open-source@amazon.com" <nh-open-source@amazon.com>
Subject: Re: [PATCH v6] Add VIRTIO_F_DMB (Device Memory Buffer)
Thread-Topic: [PATCH v6] Add VIRTIO_F_DMB (Device Memory Buffer)
Thread-Index: AQHdi8hISF3ARlmLdEuh4dRfhMMHeA==
Date: Mon, 14 Dec 2026 12:40:22 +0000
Message-ID: <bc725f93-6cd8-41cb-9669-0b5a3e2cef25@amazon.com>
References: <20261109143451.60558-1-jaspwise@amazon.co.uk>
 <52fe27d3-e926-4282-b145-e0dae8b42310@invisiblethingslab.com>
 <20261214063253-mutt-send-email-mst@kernel.org>
 <b656fb5f-cbe7-4c17-ba0c-37667dc085dd@invisiblethingslab.com>
 <20261214065305-mutt-send-email-mst@kernel.org>
 <24795351-4d20-4ad2-a08d-72ed50dd9657@invisiblethingslab.com>
 <20261214073036-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261214073036-mutt-send-email-mst@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FRVP281MB744463:EE_|FRSP281MB6130:EE_
x-ms-office365-filtering-correlation-id: 157198d6-4c26-4d4c-2532-08df59df6b7d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|4143699003|261009223027099003|6133799003|3023799007|38070700021|18002099003|22082099003|261026121527099003|261102123227099003|261028144727099003|261021121427099003|261022115727099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|261021135927099003|10067099003;
x-microsoft-antispam-message-info: tAq2rpibzNeBesK9rg6FamDNDAoIk76/wJFZIkTpt1nbekz24w7G8eeprpifc0zRjV1RJBwoV3XxVEsn1f4/Lo175guN5zY38JKmweDo9aYYZgGykasTbEmUSksRZVdEeKWFTfO2b2ja2EhECl4CPyF3jeQAOapLDIo0hyPt1fqCSs45xJv5UYYReLJbn8USQl98s/jSUkjRTg2yVGlsmmgn8zQ9FsBSMMm72fyVrri2xT/zhfperrc82aq6V5kvMkTAr6TmClfELQd0YAjDsSdzewU8LvFwsLHs6m7HBTKfYWD6qMW8svkOU32x5bq0iHV/3NLmHAyydaVe2rLSQyWGdGexa8DcC+AEJcSHV19cXUjBFx/7nVeUD9r/WtVhrIJlKaLExHSoxGRPZy1xiL2LPuRyzhZ2Y9aCH4t+yzLyuLVkAtEc4tm0m63y5ZFdl/AUceyBJJeYnVRd3l5W+cznRPzTd9U4KTxL4yrc0j7pDK0Y1dmEFHy7slm4IYSHSSfMxnTl5JynLtO6eWAP/N6yBAWcY4VKa3tJcTl9jYSUSqMfJe1c/9/dpcPDTm3p67X45fvTf9NAhxSFsuxP/AqLyWXXjc0blBbXHLAKO8uDl7lw46SWYkLXvf0ar4TkJDNRkobAX7D24aRyIqR9ubNlvLCcUGBrIZ2V9hg+pUVMHAvVYE498VEgcMmK7uI8
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(3023799007)(38070700021)(18002099003)(22082099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022115727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?anBKQWVDM3VzVGh5ZXdqOVl4ay9XL3hMRGJoMk9jbVZqcXE5MGJNaHhsQTJj?=
 =?utf-8?B?L0g3L2JOTm11OWdSYnJtL0szQWtwbnBhTlVIemFkbVVSaS9FTUN5RDZkQVZk?=
 =?utf-8?B?d0EwaEIzVEMxbXRxWDIza25BeGUzWTlFamYyRXdDck5LWFIwVENiNFF5cGds?=
 =?utf-8?B?d2U0R09NYW5HeThERGhJUHNqSDRlVTIwWWJlZHp2aE1zSWxqaER5Nm1UZFBi?=
 =?utf-8?B?clJWQUxZandiNlRQSVExSFVGdFFscWZ5UVZQSFBUVkw2S0tpU2pmOXJNNkNN?=
 =?utf-8?B?UWJaQmphL3hYRGZYcWNLQkpwNUZTK00wVGxNZ0pMaU1BUXlvZnNsRTArRUtm?=
 =?utf-8?B?KzErMTIzVFlyS2hQYm5FeWhjckdPWUFoSTJsTUpjb281ODU1U1hnTGZUTFM4?=
 =?utf-8?B?YnFDZ2x1VlhWdmVkRExjQ2VyL2syK1MxMEpzTGtRUlVkendQTkxTNG9JTlhr?=
 =?utf-8?B?djVyU1lxc05oUWg0K2pXRkI1QWVYRDh6LzZxMUlraGpWM21MZFBCRUlyWU1J?=
 =?utf-8?B?VzRBQWxHTXVad0o1QzByNFpvd3l6WVh2ek5Ndlg4R0NSdVFMc0M0WWVySU5s?=
 =?utf-8?B?M05mZjA5eUw2OVZGWWxiWDFUNTBseTZ0dTNlT09sMS9JVThmN3ZBakdHR1d2?=
 =?utf-8?B?WHRNQnFFeEh6RitEM1ZseTVTaWpqSnZvdWlvNitMc05XczFUYnFMUGduUWhv?=
 =?utf-8?B?dVRkKy9sSGlwY3ZXTGpwdHE1Vy9EMjZHV1FZSkZJcGp6aFlLRjNMeWhOUDk0?=
 =?utf-8?B?SElDMXBwTVFiaEtFYWdYVHRZNkZjY3RtWWNmTWxndGREOFFHS3Z5THJORGhz?=
 =?utf-8?B?TkRhVFpreDZ0L2FDVlp5WXp3bmJhemxkSUl4MjRFTG5ZekZ3NGd4MGczRVp0?=
 =?utf-8?B?RmtEOGFMSWFQckFDOHVNdndROVo5a0NhQ21ZTmhGYTdVYUc0amJWMGp0N0Yw?=
 =?utf-8?B?bjJQWlljZHZSVnRkUTVUeTVLS3JmcGlXeFYzY1NHc2V4NG00dFFoSWRNY2hW?=
 =?utf-8?B?MjZkWWl3V2E5b3pOUXBIL0dBMXZVU1A4T1ZGU2VNcjlUR3VmVm9tS3hhMjRQ?=
 =?utf-8?B?MkpjU1FLNnRydzVwUFFpS2ZvUXhQNjlDUHh3NUExbkl3WkpaQTR3YkkySnIz?=
 =?utf-8?B?NVhrYk83RXM4N1lVa1REa2NMUDM0UXZmMjZLM0N6K3hOOXFuSk9wTFRlZDNB?=
 =?utf-8?B?b0pldTA0KzRickN2UkdlZlpiOFdoVHcxZ2tVQkhBNnd0UnhEOVRvbXhtSDhB?=
 =?utf-8?B?NGpNTXVmVWM5UGdrWUxRZE5DQ3dLckNYZTZ5M1RoQjdMa1FaS0hiTW44QXBi?=
 =?utf-8?B?SjY1QVhQa2tYK3Urc0dyRW1TOHlZNktjWnFVOEtsN1RXcG0zNXlVSGVPZnl2?=
 =?utf-8?B?V1R4ajA1S2lyYWRpcktkUFhIMkhNNDFEZ1dNK0pSaVJqeUJTRWhLdS8yTmlK?=
 =?utf-8?B?STQ0NzRIUzI4NW8xSmJDbFdXZmFVSTAybkdqcUk0UnZpdVdmZ0c3VXpmTXkz?=
 =?utf-8?B?MG5rK1hXQ0lFRWdNY1JmSnQyZElRR1EwellpeGF5UXNDdUsvTTFwS1hoQjd1?=
 =?utf-8?B?dzFkWkFYdEROeit5Mld5ejYvN2JRc1VVYVY3T1JuTUFlVURDNDBMcG1rdDdy?=
 =?utf-8?B?WmZPZlZSTmwrL0hTQWlrWkRxYkNXUHRlTlVGV1BPMlFTL2h1VTdBM3JCenV6?=
 =?utf-8?B?SXVRNTh6Zm9rRk9ScktuQUdVb25nRkhDSWxad21hNGtweVk2VU1sSHh5dFFN?=
 =?utf-8?B?ejMwdDZFYzVtMm91TmxJSlAvY0VCNFp5WE1ZK2M2T1llcU81RTF4aDVuUmM3?=
 =?utf-8?B?KzBBTDVVRk1pSjJ0UU1HWEcvWlNSZjRFdEM3S1JmVmlEbUZsWUZHWlB6TExk?=
 =?utf-8?B?YnYyMC96Lzc3b0kyelRlYjB6SjhzeFYrd1cxWC9sMGMvR0JaT20xZVdoMEg0?=
 =?utf-8?B?bUVwa1pJMUVKTGJxdHZlUU1FV1N3cnhHbEpadS9WNENXWjVTdU1HZGlxSzdi?=
 =?utf-8?B?RS9qS0NjVEdLeFVSNFNLUmllZHdEckl4ZjI4VlBHMlE2YS9FNVp6SVRydzFm?=
 =?utf-8?B?dFB4MHRGcjBTZHZuMkI1V1psMFloUlkvYTlHdHpzajBaWWhjcFBxT0RmT0hk?=
 =?utf-8?B?S1BobEhYaW1rTW02b0NJdlp4bi93elBrUm1udk9wQWpsVVZYblo3YjZGNVpi?=
 =?utf-8?B?NUdhRFRmeFYwVXlvTXhlSnJoVEFBVFN6TnVqSkZSSVM2b0dqVGFRdG94MGF0?=
 =?utf-8?B?d0s5bnMwZHN0M3ZhdjI5Q1Zoc1RlZXREc0Y0ek5saHU2SVpSYmN4S1Q0eWtB?=
 =?utf-8?Q?uw4kDZAFR0gJ6YGwcH?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <70F87BB406C39A4AB612EFE23450EB71@DEUP281.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: gcbpnilz82dEAPxqALpiTbDAvGjf5APJu0EBKWBU+Z3JWVRHcBP31gEgOuDGrQce0H0UHO/uM58bQz3MGu8/ieNwzlvegbjMZEQoxOAi2Grw1GpJEZLJ0PrXwH53Z+/gtjluMvWfhEB2Qh+PRvGeqCYa8oeqgZ4vA3gxle2uBFyg8okIkXpdgqYyBJpNdye53JLhDn/+LKhEOVtF3k5ZiwZ/gE0lpCqxAspYuyAoSk6XzJRhZPEd0oI4QI6m1AbzGZC8wuvituKFdpV/cOKnSINfZ3aPuZk6z39+okAd/kj4A2ti8KwGuNs23RVUewQ/IXbo0PdzJiaqGSIwM7hz5g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 157198d6-4c26-4d4c-2532-08df59df6b7d
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 12:40:22.5347
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kpPBelPyNVAEP4K76jubX28eqW9qVqZTrn1vI7OZ1It6roXqStgsWl3mrvFBnX1z
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRSP281MB6130
X-OriginatorOrg: amazon.de

SGV5IFZhbCwNCg0KT24gMTQuMTIuMjYgMTM6MzQsIE1pY2hhZWwgUy4gVHNpcmtpbiB3cm90ZToN
Cj4NCj4gT24gTW9uLCBEZWMgMTQsIDIwMjYgYXQgMDk6MTA6MTdBTSAtMDMwMCwgVmFsIFBhY2tl
dHQgd3JvdGU6DQo+PiBPbiAxMi8xNC8yNiA4OjUzIEFNLCBNaWNoYWVsIFMuIFRzaXJraW4gd3Jv
dGU6DQo+Pj4gT24gTW9uLCBEZWMgMTQsIDIwMjYgYXQgMDg6NTE6NThBTSAtMDMwMCwgVmFsIFBh
Y2tldHQgd3JvdGU6DQo+Pj4+IE9uIDEyLzE0LzI2IDg6MzMgQU0sIE1pY2hhZWwgUy4gVHNpcmtp
biB3cm90ZToNCj4+Pj4+IE9uIE1vbiwgRGVjIDE0LCAyMDI2IGF0IDA4OjI5OjM1QU0gLTAzMDAs
IFZhbCBQYWNrZXR0IHdyb3RlOg0KPj4+Pj4+IEhpLA0KPj4+Pj4+DQo+Pj4+Pj4gT24gMTEvOS8y
NiAxMTozNCBBTSwgSmFzcGVyIFdpc2Ugd3JvdGU6DQo+Pj4+Pj4+IEZyb206IEFsZXhhbmRlciBH
cmFmIDxncmFmQGFtYXpvbi5jb20+DQo+Pj4+Pj4+DQo+Pj4+Pj4+IFZpcnRpbyBkZXZpY2VzIGFz
c3VtZSBSL1cgYWNjZXNzIG9mIGd1ZXN0IFJBTSB0byBwZXJmb3JtIERNQSBpbnRvIGl0IHRvDQo+
Pj4+Pj4+IGFjY2VzcyBpdHMgdmlydCBxdWV1ZXMgYW5kIGRhdGEgdG8gb3BlcmF0ZSBvbi4gVGhp
cyBiYXNpYyBhc3N1bXB0aW9uDQo+Pj4+Pj4+IGxlYWRzIHRvIG11bHRpcGxlIHByb2JsZW1zOg0K
Pj4+Pj4+Pg0KPj4+Pj4+PiBDb25maWRlbnRpYWwgQ29tcHV0ZSAtIEluIFNFVi1TTlAgb3IgVERY
LCB0aGUgaG9zdCBoYXMgbm8gZGlyZWN0IGFjY2Vzcw0KPj4+Pj4+PiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICB0byBhbGwgb2YgZ3Vlc3QgUkFNLiBXZSB3b3JrIGFyb3VuZCBETUEgYWNjZXNz
IGJ5DQo+Pj4+Pj4+ICAgICAgICAgICAgICAgICAgICAgICAgICAgIGhhdmluZyB0aGUgZ3Vlc3Qg
bGltaXQgRE1BIGFjY2VzcyB0byBhIGNvbW1vbg0KPj4+Pj4+PiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBzaGFyZWQgbWVtb3J5IHdpbmRvdyBiZXR3ZWVuIGd1ZXN0IGFuZCBob3N0DQo+Pj4+
Pj4+ICAgICAgICAgICAgICAgICAgICAgICAgICAgIChzd2lvdGxiKS4NCj4+Pj4+Pj4NCj4+Pj4+
Pj4gVmhvc3QtdXNlciAtIHZob3N0LXVzZXIgYmFja2VuZHMgcmVxdWlyZSBhY2Nlc3MgdG8gYWxs
IGd1ZXN0IG1lbW9yeSwgbm90DQo+Pj4+Pj4+ICAgICAgICAgICAgICAgICAgb25seSB0aGUgbWVt
b3J5IHRoZXkgYXJlIGFjdHVhbGx5IHN1cHBvc2VkIHRvIGFjY2Vzcy4gVGhpcw0KPj4+Pj4+PiAg
ICAgICAgICAgICAgICAgIGlzIGZpbmUgZm9yIHRydXN0ZWQgYmFja2VuZHMsIGJ1dCBpZiB5b3Ug
d2FudCB0byBsaW1pdA0KPj4+Pj4+PiAgICAgICAgICAgICAgICAgIHZpc2liaWxpdHkgaW50byBn
dWVzdCwgeW91IG5lZWQgdG8gZG8gd2VpcmQgc3R1bnRzIGxpa2UNCj4+Pj4+Pj4gICAgICAgICAg
ICAgICAgICBib3VuY2luZyBtZW1vcnkgaW4gdGhlIHZtbSBbMV0uDQo+Pj4+Pj4gICAgRnJvbSB0
aGUgUXViZXMgT1Mgc2lkZSwgd2UndmUgYmVlbiB3b3JraW5nIG9uIHZpcnRpby1ncHUgb24gWGVu
ICh3aXRoIGENCj4+Pj4+PiB2aG9zdC11c2VyIGJhY2tlbmQgKyBhIGZyb250ZW5kIGltcGxlbWVu
dGluZyB2aXJ0aW8tbW1pbyBvbiBYZW4gUFZIKSwgYW5kIGl0DQo+Pj4+Pj4gdHVybnMgb3V0IHdl
IGFsc28gaGF2ZSBhIG5lZWQgZm9yIGEgZml4ZWQgcmVnaW9u4oCmIGJ1dCAqbm90KiBmb3IgcmVz
dHJpY3Rpb24sDQo+Pj4+Pj4gcmF0aGVyIGEgcG9vbC9hcmVuYSByZWdpb24gZm9yIHBlcmZvcm1h
bmNlLg0KPj4+Pj4+DQo+Pj4+Pj4gT3VyIHVzZSBvZiBYZW4gZ3JhbnRzIGFscmVhZHkgcmVzdHJp
Y3RzIGhvc3QgdmlzaWJpbGl0eSBpbnRvIGd1ZXN0IFJBTSB0bw0KPj4+Pj4+IG9ubHkgdGhlIHJl
Z2lvbnMgdGhlIGd1ZXN0IHNwZWNpZmljYWxseSB3YW50cyB0byBzaGFyZSDigJRkeW5hbWljYWxs
eeKAlCBhbmQgdGhlDQo+Pj4+Pj4gTGludXgga2VybmVsIGFscmVhZHkgaGFzIERNQSBob29rcyBm
b3IgdmlydGlvIGRldmljZXMgdGhhdCBncmFudCB0aGUgbWVtb3J5DQo+Pj4+Pj4gdXNlZCBmb3Ig
dmlydHF1ZXVlcywgcGF5bG9hZHMgYW5kIHNvIG9uIHRvIHRoZSBiYWNrZW5kICgiaG9zdCIpIGRv
bWFpbi4NCj4+Pj4+Pg0KPj4+Pj4+IEhvd2V2ZXIsIHdlIGVuZGVkIHVwIGhpdHRpbmcgYSBwZXJm
b3JtYW5jZSB3YWxsIHVzaW5nIHRoYXQgbW9kZWwgYXMtaXM6IHRoZQ0KPj4+Pj4+IGdwdSBiYWNr
ZW5kIHdhcyBjb25zdGFudGx5IG1hcHBpbmctdW5tYXBwaW5nIHRoZSBwYXlsb2FkcyAoY29tbWFu
ZCBidWZmZXJzDQo+Pj4+Pj4gYW5kIHN1Y2gpIHRocm91Z2ggdmVyeSBzbG93IGh5cGVyY2FsbHMu
IEFuZCB0byBmaXggdGhhdCwgSSd2ZSBpbXBsZW1lbnRlZCBhDQo+Pj4+Pj4gY3VzdG9tIHByZS1h
bGxvY2F0ZWQgYXJlbmEgcmVnaW9uLCB3aGljaCBpc+KApiB3ZWFrZXIgYnV0IHZhZ3VlbHkgKnJl
bGF0ZWQqIHRvDQo+Pj4+Pj4gdGhpcyBwcm9wb3NhbCBvdmVyYWxsIEkgdGhpbms/DQo+Pj4+Pj4N
Cj4+Pj4+PiAoSW4gb3VyIGNhc2UgdGhlIHBvb2wgaXMgb3duZWQgYnkgdGhlIGd1ZXN0IGRyaXZl
ciwgd2hpY2ggd3JpdGVzIHBvb2wNCj4+Pj4+PiBiYXNlL2xlbiB0byBNTUlPIGNvbmZpZyByZWdp
b24gb24gcHJvYmUuIFRoZSBiYWNrZW5kIHVzZXMgdGhhdCB0byBlYWdlcmx5DQo+Pj4+Pj4gbWFw
IHRoYXQgYWhlYWQtb2YtdGltZSBhbmQgc2hhcmUgd2l0aCB0aGUgZnJvbnRlbmQsIHdoaWNoIHJl
dXNlcyB0aGUgbWFwcGluZw0KPj4+Pj4+IHdoZW5ldmVyIGEgcGF5bG9hZCBhZGRyZXNzIGZhbGxz
IGludG8gdGhlIG1hcHBlZCByZWdpb24uKQ0KPj4+Pj4+DQo+Pj4+Pj4+IFRvIHJlc3RyaWN0IERN
QSB2aXNpYmlsaXR5LCB2aXJ0aW8taW9tbXUgYWxsb3dzIHRoZSBndWVzdCB0byBvcGVuIHNwZWNp
ZmljDQo+Pj4+Pj4+IHdpbmRvd3MgaW50byBndWVzdCBtZW1vcnkgdG8gdGhlIGRldmljZSwgYnV0
IGl0IGNvbWVzIHdpdGggaXRzIG93biBiYWcNCj4+Pj4+Pj4gb2YgcHJvYmxlbXMsIHN1Y2ggYXMg
ZHluYW1pYyBhbGxvY2F0aW9ucyBhbmQgY29tcGxpY2F0ZWQgZGV2aWNlIDwtPg0KPj4+Pj4+PiBp
b21tdSBjb25uZWN0aW9ucyB0aGF0IG5lZWQgdG8gYmUgcmVwcmVzZW50ZWQgcmVsaWFibHkuDQo+
Pj4+Pj4+DQo+Pj4+Pj4+IEluc3RlYWQsIGludHJvZHVjZSBhIHNpbXBsZSBtZWNoYW5pc20gdGhh
dCBsZXRzIGEgZGV2aWNlIGNvbW11bmljYXRlDQo+Pj4+Pj4+IHRocm91Z2ggaXRzIG93biBkZWRp
Y2F0ZWQgc2hhcmVkIG1lbW9yeSByZWdpb246IERldmljZSBNZW1vcnkgQnVmZmVyLg0KPj4+Pj4+
PiBBIGRldmljZSB0aGF0IG9mZmVycyBEZXZpY2UgTWVtb3J5IEJ1ZmZlciBleHBvc2VzIGEgc2hh
cmVkIG1lbW9yeQ0KPj4+Pj4+PiByZWdpb24sIG93bmVkIGJ5IHRoZSBkZXZpY2UsIGluIHdoaWNo
IHRoZSBkcml2ZXIgcGxhY2VzIHRoZSB2aXJ0cXVldWVzDQo+Pj4+Pj4+IGFuZCB0aGUgYnVmZmVy
cyB0aGV5IHJlZmVyZW5jZS4NCj4+Pj4+Pj4NCj4+Pj4+Pj4gT25jZSBWSVJUSU9fRl9ETUIgaXMg
bmVnb3RpYXRlZCwgYW4gaW1hZ2luYXJ5IHBlci1kZXZpY2UgSU9NTVUNCj4+Pj4+Pj4gdHJhbnNs
YXRlcyBidXMgYWRkcmVzcyBOIHRvIHBvc2l0aW9uIE4gaW4gdGhlIHJlZ2lvbiwgZm9yIGV2ZXJ5
IE4gZnJvbQ0KPj4+Pj4+PiAxNiB1cCB0byB0aGUgcmVnaW9uJ3MgbGVuZ3RoLCBhbmQgdHJhbnNs
YXRlcyBubyBvdGhlciBhZGRyZXNzLiBUaGF0DQo+Pj4+Pj4+IGNvdmVycyB0aGUgdmlydHF1ZXVl
cywgdGhlIGJ1ZmZlcnMsIGFuZCBtZW1vcnkgYSByZXF1ZXN0IHJlZmVycyB0bywgc3VjaA0KPj4+
Pj4+PiBhcyB0aGUgYmFja2luZyBwYWdlcyBhIEdQVSBkcml2ZXIgYXR0YWNoZXMgdG8gYSByZXNv
dXJjZS4gVG8gcHJvY2Vzcw0KPj4+Pj4+PiB2aXJ0cXVldWVzIHRoZSBkZXZpY2UgcmVhZHMgYW5k
IHdyaXRlcyBubyBndWVzdCBtZW1vcnkgb3V0c2lkZSB0aGUNCj4+Pj4+Pj4gcmVnaW9uLiBBZGRy
ZXNzZXMgdGhhdCBhcmUgcHJvdG9jb2wgbWVzc2FnZXMgYWJvdXQgZ3Vlc3QgbWVtb3J5LCBzdWNo
IGFzDQo+Pj4+Pj4+IGJhbGxvb24gcGFnZSBmcmFtZSBudW1iZXJzLCBrZWVwIHRoZSBtZWFuaW5n
IHRoZWlyIGRldmljZSB0eXBlIGdpdmVzDQo+Pj4+Pj4+IHRoZW0uDQo+Pj4+Pj4gLi5idXQgd2Ug
ZG9uJ3Qgd2FudCBpdCB0byBhZmZlY3QgdGhlIGJhY2tpbmcgcGFnZXMgb2YgZ3Vlc3QgYmxvYnMN
Cj4+Pj4+PiAodmlydGlvX2dwdV9tZW1fZW50cnkpLCB0aG9zZSBkZWxpYmVyYXRlbHkgY29tZSBm
cm9tIGFyYml0cmFyeSBndWVzdA0KPj4+Pj4+IHVzZXJzcGFjZSBhcHBsaWNhdGlvbnMgKEkgaGF2
ZSBpbiBmYWN0IHByb3Bvc2VkIHNwZWMgY2hhbmdlcyB0byB1cHN0cmVhbQ0KPj4+Pj4+IHdoYXQg
d2UncmUgZG9pbmcgdGhlcmVbMV0pLg0KPj4+Pj4+DQo+Pj4+Pj4gV2Ugb25seSB3YW50IGEgZml4
ZWQgbWVtb3J5IHBvb2wgdG8gYXZvaWQgZHluYW1pYyBzaGFyZS11bnNoYXJlIG1hcC11bm1hcA0K
Pj4+Pj4+IGNodXJuIHJpZ2h0IG5vdy4gSXQgd291bGQgYmUgbmljZSBpZiB3ZSBjb3VsZCBzb21l
aG93IGZpdCBvdXIgdXNlIGNhc2UgaW50bw0KPj4+Pj4+IHRoaXMgcHJvcG9zYWwgaWYgaXQgZ2V0
cyBhY2NlcHRlZCBhbmQgaW1wbGVtZW50ZWQsIHRvIG5vdCBoYXZlIG1vcmUgdGhhbiBvbmUNCj4+
Pj4+PiBmaXhlZC1wb29sLXNoYXBlZCB0aGluZyBpbiB0aGUgQVBJIHN1cmZhY2UhIGJ1dCB0aGlz
IGRpZmZlcmVuY2UgaXMgbWFraW5nDQo+Pj4+Pj4gdGhhdCBzZWVtIGEgYml0IGRpZmZpY3VsdC4N
Cj4+Pj4+Pg0KPj4+Pj4+IElmIHlvdSBoYXZlIGFueSBpZGVhcyBvbiBob3cgdGhhdCBtaWdodCBm
aXQgaW50byB5b3VyIGRlc2lnbiwgcGxlYXNlIHRlbGwNCj4+Pj4+PiBtZSENCj4+Pj4+Pg0KPj4+
Pj4+DQo+Pj4+Pj4gWzFdOiBodHRwczovL2xvcmUua2VybmVsLm9yZy92aXJ0aW8tY29tbWVudC8y
MDI2MTEyNDIxMTkzMS44MDk5ODItMS12YWxAaW52aXNpYmxldGhpbmdzbGFiLmNvbS8NCj4+Pj4+
IFNvIHdoYXQgaXMgd3Jvbmcgd2l0aCBqdXN0IG1hcHBpbmcgdGhpcyBwb29sIGluIGEgdmlvbW11
Pw0KPj4+PiBYZW4gZ3JhbnQtZG1hLW9wcyBpcyBhbHJlYWR5IG91ciAiaW9tbXUiOyBtYXBwaW5n
IHRoZSBwb29sIGlzIG5vdCBhbiBpc3N1ZS4NCj4+Pj4NCj4+Pj4gSSdtIHRhbGtpbmcgbW9yZSBh
Ym91dCB0aGUgZW50aXJlIGNvbmNlcHQgb2YgaGF2aW5nIGEgZml4ZWQgcG9vbC9yZWdpb24NCj4+
Pj4gdGhhdCdzIG5lZ290aWF0ZWQgYmV0d2VlbiBib3RoIHNpZGVzLCBhbmQgaGF2aW5nIHRoZSBr
ZXJuZWwgYWxsb2NhdGUNCj4+Pj4gdmlydHF1ZXVlIHBheWxvYWRzIGZyb20gaXQuDQo+Pj4+DQo+
Pj4+IFNvIGZhciwgTGludXggaGFzIGJlZW4gdXNpbmcgc3RyYWlnaHQga3ZtYWxsb2Mva21lbV9j
YWNoZV96YWxsb2MvZXRjLiBmb3INCj4+Pj4gYWxsIG9mIGl0IOKAlCBJIGhhdmUgY3VzdG9tIGxv
Y2FsIHBhdGNoZXMgdGhhdCBkbyBnZW5fYWxsb2MgZnJvbSB0aGUgcG9vbCwgYW5kDQo+Pj4+IGN1
c3RvbSBNTUlPIGNvbmZpZyByZWdzIHRvIG5lZ290aWF0ZSB0aGUgcG9vbC4NCj4+Pj4NCj4+Pj4g
RE1CIHNvdW5kcyBzaW1pbGFyIGJlY2F1c2UgaXQgYWxzbyBuZWdvdGlhdGVzIGEgZml4ZWQgcmVn
aW9uIChidXQgcHJvdmlkZWQNCj4+Pj4gYnkgdGhlIGRldmljZSBhcyBTSE0sIG5vdCBieSB0aGUg
Z3Vlc3QpLCBhbmQgc28gaXQgd291bGQgYWxzbyBpbnZvbHZlIGhhdmluZw0KPj4+PiB0aGUgZ3Vl
c3Qgc3ViYWxsb2NhdGUgZnJvbSBzYWlkIHJlZ2lvbj8uLg0KPj4+Pg0KPj4+PiBUaGUgbWFpbCBh
Ym92ZSBzYXlzICJ2aXJ0aW8taW9tbXUgYWxsb3dzIHRoZSBndWVzdCB0byBvcGVuIHNwZWNpZmlj
IHdpbmRvd3MNCj4+Pj4gaW50byBndWVzdCBtZW1vcnkgdG8gdGhlIGRldmljZSwgYnV0IGl0IGNv
bWVzIHdpdGggaXRzIG93biBiYWcgb2YgcHJvYmxlbXMsDQo+Pj4+IHN1Y2ggYXMgZHluYW1pYyBh
bGxvY2F0aW9ucyIuIFdlbGwsIHdlIGFsc28gaGF2ZSBzcGVjaWZpYyB3aW5kb3dzIGludG8gZ3Vl
c3QNCj4+Pj4gbWVtb3J5IHdvcmtpbmcganVzdCBmaW5lLCBhbmQgdGhlIGR5bmFtaWMgYWxsb2Nh
dGlvbnMgdHVybmVkIG91dCB0byBiZSBhDQo+Pj4+IHByb2JsZW0gaW5kZWVkIOKAlCBhIHBlcmZv
cm1hbmNlIG9uZS4uDQo+Pj4gU28gLi4uIGRvbid0IGRvIGR5bmFtaWMgYWxsb2NhdGlvbnM/IFdo
YXQgaXMgZm9yY2luZyB5b3UgdG8gZG8gdGhlbT8NCj4+IEkndmUganVzdCBzYWlkIHRoYXQgTGlu
dXggaGFzIGJlZW4gZHluYW1pY2FsbHkgYWxsb2NhdGluZyBmcm9tIGFueXdoZXJlDQo+PiBzaW5j
ZSBmb3JldmVyLCBhbmQgSSBoYXZlIHBhdGNoZXMgdG8gbWFrZSBpdCBub3QgZG8gdGhhdCwgYnV0
IHRoYXQNCj4+IGluaGVyZW50bHkgaW52b2x2ZXMgbmVnb3RpYXRpbmcgYSBmaXhlZCByZWdpb24g
d2l0aCB0aGUgZGV2aWNlIGJhY2tlbmQuDQo+IFRoaXMgaXMgd2hhdCBJIGRvIG5vdCBnZXQuIFdo
YXQgZG9lcyB0aGUgZGV2aWNlIGNhcmU/IEdpdmUgaXQgYW4NCj4gYWRkcmVzcywgaXQgd2lsbCBh
Y2Nlc3MuIFdoZXJlIGRvZXMgdGhlIG5lZWQgZm9yIG5lZ290aWF0aW9uIGNvbWUgZnJvbT8NCj4N
Cj4+IE5vDQo+PiBvbmUgaXMgZm9yY2luZyBhbnl0aGluZywgSSdtIGxpdGVyYWxseSByZXBseWlu
ZyB0byBhIHByb3Bvc2FsIHRoYXQgaW52b2x2ZXMNCj4+IHN0YW5kYXJkaXppbmcgc3VjaCBhIGZp
eGVkIHJlZ2lvbiBiZWNhdXNlIEkgd291bGQgbGlrZSB0byByZWR1Y2UNCj4+IG5vbi1zdGFuZGFy
ZCBtb2RpZmljYXRpb25zIGFuZCBzdGFuZGFyZGl6ZS91cHN0cmVhbSB3aGF0J3MgcG9zc2libGUu
DQo+Pg0KPj4gWW91IGhhdmUgbm90IG9mZmVyZWQgYW55IGlkZWFzIG9uIGhvdyB0aGF0IGNvdWxk
IHNvbWVob3cgYmUgZG9uZSB3aXRob3V0DQo+PiBtb2RpZnlpbmcgdGhlIHNwZWMsIG9ubHkgc2hv
cnQgZGlzbWlzc2l2ZSAianVzdCBkbyBYIiByZXBsaWVzIHdpdGhvdXQNCj4+IHVuZGVyc3RhbmRp
bmcgdGhlIGlzc3VlLg0KPj4NCj4+DQo+PiB+dmFsDQo+IFNvcnJ5IGlmIHRoaXMgc291bmRzIGRp
c21pc3NpdmUgYnV0IHllcywgSSBhYnNvbHV0ZWx5IGRvbid0IHVuZGVyc3RhbmQNCj4gdGhlIGlz
c3VlLiAgSSBjYW4ganVzdCBsZXQgaXQgYmUsIG9yIHlvdSBjYW4gdHJ5IGV4cGxhaW5pbmcgYW5k
IG1heWJlIEkNCj4gd2lsbCBzZWUgYSB3YXkgdG8gZXh0ZW5kIHRoaXMgdG8gY292ZXIgeW91ciB1
c2VjYXNlLCBvciBzdWdnZXN0IGENCj4gc2ltcGxlciB3YXkgZm9yIHlvdS4gIFRoYXQncyB1cCB0
byB5b3UuDQo+IE9yIG1heWJlIEFsZXggdW5kZXJzdGFuZHMgYW5kIHdpbGwgYW5zd2VyLg0KDQoN
ClJlYWRpbmcgdGhyb3VnaCB0aGUgdXNlIGNhc2UsIGl0IHNvdW5kcyBsaWtlIGl0cyBzZW1hbnRp
Y3MgYXJlIHZlcnkgDQpzcGVjaWZpYyB0byB0aGUgdmlydGlvLWdwdSB1c2UgY2FzZTogQSBwcmUt
YWxsb2NhdGVkIG1lbW9yeSByZWdpb24gdGhhdCANCmJvdGggaG9zdCBhbmQgZ3Vlc3Qgc2hhcmUg
Zm9yIGEgc3BlY2lmaWMgc3Vic2V0IG9mIG9wZXJhdGlvbnMuIEl0J3MgDQpzbGlnaHRseSBkaWZm
ZXJlbnQgZnJvbSB3aGF0IERNQiB0YXJnZXRzIChhIHByZS1hbGxvY2F0ZWQgbWVtb3J5IHJlZ2lv
biANCnRoYXQgYm90aCBob3N0IGFuZCBndWVzdCBzaGFyZSBmb3IgKmFsbCogbWVtb3J5IGFjY2Vz
cykuDQoNClNpbmNlIHRoZSBzZW1hbnRpYyBpcyB0aWVkIHRvIGluZGl2aWR1YWwgY29tbWFuZHMv
YnVmZmVycywgbWF5YmUgdGhlIA0Kc29sdXRpb24geW91J3JlIGxvb2tpbmcgZm9yIGNvdWxkIGFs
c28gYmUgdGllZCBkaXJlY3RseSBpbnRvIHZpcnRpby1ncHU/IA0KSWYgeW91J3JlIGludGVyZXN0
ZWQgaW4gYSBwcmUtbWFwcGVkIHNoYXJlZCBtZW1vcnkgcmVnaW9uLCB3b3VsZCBhbiBTSE0gDQpy
ZWdpb24gdGhhdCBpcyBkZWZpbmVkIGFzICJtZW1vcnkgaXMgYWx3YXlzIGJhY2tlZCBieSB0aGUg
aG9zdCIgd29yaz8gDQpUaGVuIHRoZSBob3N0IGNvdWxkIG9wdGlvbmFsbHkgcHJvdmlkZSBvbmUg
YXMgcGFydCBvZiBpdHMgdmlydGlvLWdwdSANCmRldmljZSBhbmQgdGhlIGRyaXZlciBjb3VsZCB0
aGVuIGNob29zZSB0byBjb25zdW1lIGl0IGZvciB0aGUgYnVmZmVycyANCnlvdSB3aXNoIHRvIHB1
dCBpbnRvIHRoaXMgcmVnaW9uIGluc3RlYWQgb2YgeW91ciBnZW5lcmFsIHB1cnBvc2UgYWRkcmVz
cyANCnNwYWNlLg0KDQoNCkFsZXgNCg==
