Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870187;
	b=f2MyHcrKiWlz3rpfYLayNDZ57aT23nQhEjD6k76cjL33Sz8gfChQF+f4lzI2Jp86G3IW
	 N4KCD5Rm0/cuCbC9Y6NlBWlhwNr18wkiwz7gcw+TFK0O4T9O9cEDuXAzXBpt9tOrH5mAg
	 mKd+LRhFw1sOOdOn5ikVXqC9JtOUjJDtI1+QbY9nV+jCVC6xH7WMKV/GuqmyKqwXpRtBc
	 Ru+UaMOVT/qoAiL6lrbjgPPqNvwMKWs1ynTqyd45ipCoKoEkyUEpEZQm0Ro8MuMqNUjNe
	 Oi9+FXjuU5bzDIBzXSt6ONZO2J4YFPEHD1kyOjIUAg/BrNGSyXZKRW3qVuda7hC5K6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870187;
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
	bh=K9i0zAwoT2sr48YVrsuDffdVuraP6muaR0wxMHc4zJU=;
	b=rARnXcEECR1Yc4iIx6w+eU2tM8plXy7UnsN9M/K13u6NMGMtsPoKz87Pe6VsbZ9hyJGd
	 diLwljNj/8C8W5gSoz6Q1bU5CuhUo/O/yR3cKOxjFIHFW3jf7eJZeR2rJ0s7NmDKGrPUW
	 TAHnWk50YE3TnXJAMk/22HDx6wK3LA2g7tYYCJChdOiBEIdVeo+OAR2lOsEHJvVQE07Jl
	 txDNy1eICmq6XMAu08u3ljYDnBX6Lugi7ekaOIPKOAN6rGqqAsJ0a8lU9Vi3B4RbzftKc
	 I/+s5Zj4IRccSNoKjIJHEfxCw95Xl3ImTXK7xuzeAjrzcSjRcEpKkYmcFUM+5MhyVsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WcdPZ189;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.48
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012048.outbound.protection.outlook.com [52.101.53.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7FD606A31A
	for <virtio-comment@lists.linux.dev>; Thu, 10 Dec 2026 02:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WcdPZ189
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uBlJdNgRLeUdRrLZDyebpNbvQNt1dkF4zco0VMkRZGF10OqYc4GKwHFc4eyB7s3JDdqdrr1jQxhX498Mzdp250xWzdWRALgsb0gxunYoYKwWW6DntU1+kRTUJhOOzTiF67nMYzdTttZrT6ZsS9O78oIAIhTsROTXOfbtTIY6x+cQY8oWprW4u0NhSXNsycydjyheHSYInHMOUgieJMXjEFhd9nc62Be9VlWb73lbLPBUeVN36Jhky3FIVDhy3UX4kTK0pJCD8gOjuaEjrLvv5KKZDVJhEVzmryaGR2jpfrm4lCGkoo81y2JtJsHKpKcAUpZ6qsGr7DQkUqaY9MznEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K9i0zAwoT2sr48YVrsuDffdVuraP6muaR0wxMHc4zJU=;
 b=Thf+45nXKr2fdkLGgwN01cdFSYodh26Sd6qE4E2+0O0+QTl+INOc5g1pAVGgbxDEGl9XbL0FenHor2ge2AmcERHzTfklpzWEYhR9lfylZ52Al6txDiAPh1WOXNmZ5kJZQ4icw8RejL2wyySZxgXi2oGBb1nIxO12IrAsO9W+GCyS/l/FKZXikwlF3t4qyodY+5oZDl7lm0A5xkhEJwjsbgtgnOl+d6bVo909EAJVI+MadzlR37TK2sEDAl00a466TmDzYINCGosqdUZYEsb4UHzEl2rhHFjqv/+vbzvG1G6zCx+gXT0vSdWI3YgnhLuOFXe7drLL2k99shHpqWfNog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K9i0zAwoT2sr48YVrsuDffdVuraP6muaR0wxMHc4zJU=;
 b=WcdPZ189pYlO6zmYiJfdz3RWQ4k2ugGXmGV9PVOyRpJrxS84ENvwzLBJekWgrjstCyYc8/4yfdMBYCbokq9prDMZq5js763P8FWdKImks14xrphg++PoWTWDimlcqGXyWDyIvHMCxB/TTluYcSAcqzNarn+kF67bocywngaHBe9iRmzBa+YRtpbyoPTZrnLG1AkHU0hBGTyxb2psVD/ekmRwD7Zq4DdfHOVSAKWlRAAXdfSiWx8g9Cl7Ey17WZnGBzpfazm3hoGQC6ZqTAdAId1tgv6eGyt0kSt+lFgRp3L7TEWCIPVjyXqUhxMpBGcDItjnofiifenHcU+7JJB+RA==
Received: from SJ0PR12MB6806.namprd12.prod.outlook.com (2603:10b6:a03:478::7)
 by DM6PR12MB4091.namprd12.prod.outlook.com (2603:10b6:5:222::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 02:36:22 +0000
Received: from SJ0PR12MB6806.namprd12.prod.outlook.com
 ([fe80::3981:4d43:82f5:adf6]) by SJ0PR12MB6806.namprd12.prod.outlook.com
 ([fe80::3981:4d43:82f5:adf6%3]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 02:36:22 +0000
From: Parav Pandit <parav@nvidia.com>
To: Peter Hilber <peter.hilber@oss.qualcomm.com>, "Michael S. Tsirkin"
	<mst@redhat.com>
CC: "virtio-comment@lists.linux.dev" <virtio-comment@lists.linux.dev>,
	Cornelia Huck <cohuck@redhat.com>, Demi Marie Obenour
	<demiobenour@gmail.com>, Manos Pitsidianakis
	<manos.pitsidianakis@linaro.org>, Dmitry Baryshkov
	<dmitry.baryshkov@oss.qualcomm.com>, Matti Moell
	<matti.moell@oss.qualcomm.com>, Jan Kiszka <jan.kiszka@siemens.com>, Stefan
 Hajnoczi <stefanha@redhat.com>, Trilok Soni <trilok.soni@oss.qualcomm.com>,
	Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: RE: [PATCH 0/2] Add vendor-specific device
Thread-Topic: [PATCH 0/2] Add vendor-specific device
Thread-Index: AQHdh8q9MGOIpk57dUeVfRftn34jFrdUyFEAgABAQYCAAIVswA==
Date: Thu, 10 Dec 2026 02:36:22 +0000
Message-ID:
 <SJ0PR12MB6806E743C3319FEB8D231E59DC542@SJ0PR12MB6806.namprd12.prod.outlook.com>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209094445-mutt-send-email-mst@kernel.org>
 <axmD1uI882pcIQFJ@QCOM-LDTZRie9bq.na.qualcomm.com>
In-Reply-To: <axmD1uI882pcIQFJ@QCOM-LDTZRie9bq.na.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR12MB6806:EE_|DM6PR12MB4091:EE_
x-ms-office365-filtering-correlation-id: 950085d6-d1e1-430d-4c19-08df566660d1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|10070799003|23010399003|366016|1800799024|56012099006|11063799006|4143699003|22082099003|18002099003|10067099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 MvMrA4sXuNPT3VfngfqRlJP6qztCQdRszfCx7AV6gX3hjbVxCk5Rg/CLxmZaMuLTTp7GjU7nBHRVS3sXQ+xb1xbkDhFWkeBUPmatBsDBgSyolcsxjQGgG2tkvhBwM/Z6B7nmYBLzcCnVjmvBc8+YJ+Xs3lrKWV3H5tNEykGd/y6UyReXAFrZSDZT3gYyym/Nv3FA/uaqPiFfjSHB52+MSsO0zuk0T7oqTrH38xFFquppB0h1ZbOvCxeBnLk//tRcmoniKMNGinlFTDZiw+N5Wbwzf+1EGlzj2eluUB+/645MWCDRZkFsqbrQ9EAG5s6NsGChPs7OXh4hkbLS7KYczCKWc2/cp5o3MSIaabLlUxLBQoxuJIIXFg2SbAHY39itK5fKy/JI/wX23F7lRdknj2p/s2JuyoO2TD71QjV7aMPum6yJCzgkW7/Pe7sy/FhEKMg3j8GpYmzx0jmd0m+Y1pnbm4NDXGGtfodYvtKlDFKggVWNGSNxSWE+bVEmLaFb4DhLPFlMYKtHeuaBUooA01UYx+hRv6YyqrZkdYWV7QrUfOjLUHAgFOtqD6nnx/3vXYKQKt9uBuqlS0laCbVudWSLy0nuNpFRENoSuTfq6DoeEDhPoMWlkPBr/LaxYlF9DxSd3NsJRIyCvlAnJqq50QfLRj8Sbbt4xU1PLvrx5ww9XR/pXa9/wXnj/UuLGkLdbKCyhaSm06k8qWohIJ62vuE7ZaQ09wOpfHOLHDjzQUE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR12MB6806.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(10070799003)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?6hniYODBm+x5CJW8O5HuQv6K17TxypdwBrQOUdIieBmapz90SNAtF1W1m60L?=
 =?us-ascii?Q?Ldc+qQCtYdL457LaI5xXNR/Q/w+CyhUPXBJ7W/NQsOe7266wy66wblCcBZRF?=
 =?us-ascii?Q?Cy/xAVe+rHv5Az/0ulCilcB9LyC/39EwsGFR+IiHtvExl5pUC95h0Jkl0u9m?=
 =?us-ascii?Q?rWumaHLJbqpG5gaEwwFvqJapn2ebLpyV0BTgHAjck85tubpN3Kc+jihP+f1E?=
 =?us-ascii?Q?CPnCqD5ISNtmTiPz9DRRKW72xzHiQK0AKkdgsI0L6kB+zfvsBkh+k3/tr1El?=
 =?us-ascii?Q?mVLjzWWGWJGAvfNzh1mH8xe9PET/LFrguMZVnofFmOfpKrRu3rPiFnk42Bt/?=
 =?us-ascii?Q?8ry+935zHyfLGEqV+B1TWwgSMdHYvZPAZQEGp9HY8arWGhWF0NvdZmLPH4MG?=
 =?us-ascii?Q?hfEYlFcnkG/0s14PvST2+nXTe4mgin02F1JBvBtU4BAYzvMr0gEtMIUo6g8s?=
 =?us-ascii?Q?X4li5rF8BrpH5yN8JP5dPqbdVktzvsqSijCpTU4yYylZTH3tZeOg1KVL7GE5?=
 =?us-ascii?Q?A9o6jD5pPiAIpS/t2iKZB96aZmP7nDeNDcavwOorirvBSBXopiwxYq7w+8Yh?=
 =?us-ascii?Q?+1maT2qCTk01Nk+/6GVStUit5TBaxQSokx3xUJ7u27nKWnkGfbuPyF67NeYH?=
 =?us-ascii?Q?b6o5khoiykuy3cHLA3419uEIOxJDHo7o96hwfQh9O2w1fatKkH0lMsL/46j1?=
 =?us-ascii?Q?OPe9LFZGrWCie1eZFmFWvp3Id00XB0bJYzDmdQHTWjHJWCINtkngli8nSxEC?=
 =?us-ascii?Q?1AAphNoWlW2Sfz6vcr+cj3MPnIn7BBBK3Jir6wtSRuG+HOUX8axYV4+Em62V?=
 =?us-ascii?Q?GPxef83GIhbrhq7qhRRNOgbePaQU14qG0hviE44C9erYfSVUyX8YYX/KpbNa?=
 =?us-ascii?Q?pahuB2q1CI2G1PpBUbu8KbcheaLZqQPPOdq2WgH5eTVuu7Tv9KtKPr7qtAG3?=
 =?us-ascii?Q?cQTrT3Rk1YtgOKGFfM251AIALFidbNhAfjYvm3rcKn0XZDOUhoyPdhIVyjEl?=
 =?us-ascii?Q?3/kaxUEpqM4P70rNVTnW19KaS6z1UjiuGVLVRpZt3eY9zOGH6WbBWRu08rVJ?=
 =?us-ascii?Q?rKzj0IaLfMlHL5ik/v0h+19RvdP3Eep3lQohbEWnIRSgFiy7kLF71qRTLzL1?=
 =?us-ascii?Q?07wS+nl/1qCC3OT5QmihgH2D8fuAoDTdMcNH2sC3kUiX/D+uP6+WPhvPHGqF?=
 =?us-ascii?Q?ZF7oIpDkKUiCOKkHKasPQhkZhPy+KUHKtJp8w9knaf1yi+/5/Nh9bAEhc/vp?=
 =?us-ascii?Q?GBb3Utunku9+nnekfgib5xtEPqBuAUac1ZtIIeYoJLP4h+V+vC1dK6a0Rb2G?=
 =?us-ascii?Q?jMwuEkSzaU2/Yh1ropQa9GpHYaG7FVgvrfWGPyii2q4iB4pg04dRWdAr6+wj?=
 =?us-ascii?Q?7Qob/iY1nSOzm3tNbzj3lT5IWiTCPs2g4D7chDUmues724DNGaXpQO9o5YFw?=
 =?us-ascii?Q?yu/iR2ZXmm0c6ycWUKEtJ8rrKzUw/voTR8N4vU2ZNZeXJroynD3CzYoCsT8g?=
 =?us-ascii?Q?iO6lBDEAvjpgcUlb3StTZfY7coFeXUAreFwNTX6auHHelJnEGWDkQHJXw5QL?=
 =?us-ascii?Q?0JBgxypkspT/X0Ebta3MQrstrDgLwK251cUJtA0+VsiWQTwNpmBz1cHs9Xnz?=
 =?us-ascii?Q?gt9EMZyZNl3UxKRqHO+6azqJDUKYHKykgv9uzdFWzr6tEmDp1HqBSHJQrjy+?=
 =?us-ascii?Q?rUxUnqi8Y+TaHGcXt2YFc22Oh9KP9PUJyMgwAXC72nla/YLkQWb7E439gzCP?=
 =?us-ascii?Q?XPuUzZ9kA6bWjR26JCbEJgr0N5dOAlsM8wmcx7CgUaaTfcJGTzeY?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 950085d6-d1e1-430d-4c19-08df566660d1
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 02:36:22.0658
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Gki0Ac2w5BXQua/sPdbgaVeY2oeBL0CudYR2gKjAKw/PN4J7chePDJW+BztcumM59kQ0CzLCrqKTdzcmOGbDaw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4091

Hi Peter,

> From: Peter Hilber <peter.hilber@oss.qualcomm.com>
> Sent: 10 December 2026 12:06 AM
>=20
> On Wed, Dec 09, 2026 at 09:45:36AM -0500, Michael S. Tsirkin wrote:
> > On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > > This series reserves device ID 52 for vendor-specific devices and add=
s a
> > > minimal device specification for them, as suggested in the discussion
> > > of the QPSFI device ID [1][2][3][4]. The series supersedes the QPSFI
> > > patch [1].
> > >
> > > The Linux DCP display driver series [5], to be updated, is planned as
> > > the first user. That driver is intended to be upstreamed.

As explained earlier few times, putting non virtio device as virtio device =
is not making any sense to me.
Please write up the motivation in the patch on why virtio community should =
take the burden of reviewing vendor specific changes.

A proper vendor neutral virtio device should be added.
or=20
non virtio spec to stay in its own vendor specific spec.
