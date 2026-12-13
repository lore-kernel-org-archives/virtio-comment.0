Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797143849;
	b=Y4VNFtv/FaxoDGUWqBssY3iG4/sMJg4EJw36QWwCjlEKRwJGP6MCrLvWYpV3YLSiGGAE
	 p884Ggtgn6uVDhaMvygc7Q55lUgDQ8BmFpgHuvBpZ2hhbGd5bjD/cFBlQF+ym+l4lt2NN
	 qh013U5HvoltbHw13d4Iv/FtEKC9j6QSNXg6NvP+Yq8F4IhgF2rm7WcNJaeG0B/Ch9B8G
	 dV8cAq9OvHHAKVoa+fggO98JVCdw+nxQT2VbT6jJ/bdTShYrM8n3fE3b/Wp7XbQrIqHKZ
	 lU0C4cn2xAgCrA/et6dQfg+g48M/NorYXea28Y6oy3lFsGhKvDuN3fbzB0pCOu2mzaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143849;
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
	bh=smwTkoGLLCEVMYBDM1TbXljVLq2zDc3ct1AcAmpCH0A=;
	b=uapVwY+pcbJY5P/LUzjfCjyr2l5Ty99/mL3nELwJF9x7/GO7p5SvenqYcFS3DrZNXKDT
	 awTAWe1otIoM2Ikb84+rKqOM8Q4VYPORQMxjvjjbk9svROV2BNgT5h9HYqL8sSFtf0cVA
	 s1jiHTe1vp8+vVNBF7jUQZIpb2RxZxkOy5ZnrQGl6tQrBpC4Hwj/nem+se688oRuEVbdi
	 C9Z3S3uwJjqZtwaF4D6nzJvQ763V3+sq6fmn2WosVhY4hSTzOTsmi5o9zYkUDAgjHhtY9
	 hkIO/Bl09kFD35b4ySr91maKrxpdqLRIOYsMzXqqHbgBCCnTfLXVhr1sGLbXZsaIYWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZxNYZJ1t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.4
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013004.outbound.protection.outlook.com [40.93.196.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06131606A31D
	for <virtio-comment@lists.linux.dev>; Sun, 13 Dec 2026 06:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06131606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZxNYZJ1t
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N+w9fucL2LDSR+znXvOm+SCKxq54M/0uWOQYggyWwfUmXi2Ah5iyOUNu/4ZEA7C5lrVYe3nUslYt2JZie9a9tFSVIgnr4RWzzt5ee1RDnkBJlsrtjpBT+7ys2PTa0eXirGNHsS5SQLXYpP9it/hikwIDDf+uUWKMePkjnygQoKCBAcG8Y39LFPYeBqDF+uCF+ZLa5duJPPiRKhUXL3cXM5FRRcHmWOLVGFmpBCmGSjEBivFBgRnlsJ/bNmSov5iloP8Ou5/ZLmmamMeBviMaC59qXXBMNV1CkcWVOLEa58ZErxNbNOkc9G1tl7UkyWDjN6Y7tsxYQnEOS3a1gmZ1zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=smwTkoGLLCEVMYBDM1TbXljVLq2zDc3ct1AcAmpCH0A=;
 b=kFj0On287AFe/+y9+VQ8YGX06XDZF1yKCybKK359QE2ew7jd244h79zw1CeuZgK9RuFUUl15eeQLijKkzEEEWl8Z0dSTcnm61Hr+xBQYeFKTYkTlPLMcTkfX7JVXarnPXjxc+/27KKVFW30ayJ57dLyvYPH5G/0FufLDDKxaT1Apj9APeQHgX5ZDXKGjVxAXHQN4KL2rKlALPQfNrzMbOrHG7XfsLgE9vgaDLpG8aETYJTwJSkkPr5qFYystrq52c6MzQ/XTTWqIGY1wEvt3Uwj/+Jgb2gFHLCD7l06BYrxmlWae3qJNaxIf2yazpbG52+57dGRpiIGqcvdw3PZVXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=smwTkoGLLCEVMYBDM1TbXljVLq2zDc3ct1AcAmpCH0A=;
 b=ZxNYZJ1tP5siGBZVMji/X1siCdorwg/rrfJO/JrpBIoabc8qwlG7+vWQfkuK+RAAlzFgynRgNfELlA4cU5tN25ztb42tZlkXQ/c9GEL5tjAooTUI4RmMAi0i7t8pikARD7zX3WmtUeTqcdxTOQXRZpidK8AYXx+zNy8zXF/qws3WCt1dSjUMqeVieLv8BsKH3DSN9sG8ahFeviQc8jgyKezr3oEif30sqkLfz+tgeW3SLLgWYaYWh9pgZhgvm1cFqCS23gLwAezfCVfd2zGTGh02mJCKGcNHifDAdqJ7HbZ3CIaeISlxhed5AA0Hty/6H0Vmy311Fj6ATJ70lCQPuw==
Received: from SJ0PR12MB6806.namprd12.prod.outlook.com (2603:10b6:a03:478::7)
 by SA0PR12MB4367.namprd12.prod.outlook.com (2603:10b6:806:94::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 06:37:23 +0000
Received: from SJ0PR12MB6806.namprd12.prod.outlook.com
 ([fe80::3981:4d43:82f5:adf6]) by SJ0PR12MB6806.namprd12.prod.outlook.com
 ([fe80::3981:4d43:82f5:adf6%3]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 06:37:23 +0000
From: Parav Pandit <parav@nvidia.com>
To: Peter Hilber <peter.hilber@oss.qualcomm.com>
CC: "Michael S. Tsirkin" <mst@redhat.com>, "virtio-comment@lists.linux.dev"
	<virtio-comment@lists.linux.dev>, Cornelia Huck <cohuck@redhat.com>, Demi
 Marie Obenour <demiobenour@gmail.com>, Manos Pitsidianakis
	<manos.pitsidianakis@linaro.org>, Dmitry Baryshkov
	<dmitry.baryshkov@oss.qualcomm.com>, Matti Moell
	<matti.moell@oss.qualcomm.com>, Jan Kiszka <jan.kiszka@siemens.com>, Stefan
 Hajnoczi <stefanha@redhat.com>, Trilok Soni <trilok.soni@oss.qualcomm.com>,
	Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: RE: [PATCH 0/2] Add vendor-specific device
Thread-Topic: [PATCH 0/2] Add vendor-specific device
Thread-Index: AQHdh8q9MGOIpk57dUeVfRftn34jFrdUyFEAgABAQYCAAIVswIACylqAgAIr0QA=
Date: Sun, 13 Dec 2026 06:37:22 +0000
Message-ID:
 <SJ0PR12MB68061A2AB63DC81EC2CF36E8DC512@SJ0PR12MB6806.namprd12.prod.outlook.com>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209094445-mutt-send-email-mst@kernel.org>
 <axmD1uI882pcIQFJ@QCOM-LDTZRie9bq.na.qualcomm.com>
 <SJ0PR12MB6806E743C3319FEB8D231E59DC542@SJ0PR12MB6806.namprd12.prod.outlook.com>
 <axrGIx3pEgAW7OMY@QCOM-LDTZRie9bq.na.qualcomm.com>
In-Reply-To: <axrGIx3pEgAW7OMY@QCOM-LDTZRie9bq.na.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR12MB6806:EE_|SA0PR12MB4367:EE_
x-ms-office365-filtering-correlation-id: e3418d17-7c7a-4df5-df2d-08df58e38b7b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|4143699003|11063799006|261022105027099003|261022075727099003|261026121527099003|261021121427099003|3023799007|18002099003|22082099003|261102124527099003|261026140227099003|261102123227099003|261028144727099003|261102130727099003|56012099006|38070700021|10067099003;
x-microsoft-antispam-message-info:
 SYyrkhmVULNpJrh4nWFtxTnNorcw341t+EN2iw3N5lJw+mUIzZVaepOX7W8OJuv3F40n7LAsGB1lRWLEmeF3QjD0TFY4FHQUS1Iwo44jfuQCy846UUxdqC1oC429LoiC3pGSbuiBVbwb4SIN81Lc88zneIvACyggjmenGyowPhLGYOE86pT53mNoCQsOTmFIn/IKtpIGa4czWNeNxoXWzXzpFtbRKSP/WWMAIvyUmGuc3IT4GYz+iFnRejNm1F6PFuulBy7ZACdTodgxH11j9ld59PjCZyfnHv30AvtkRq6tBCy3ZsJ8hgjtIgqFdfjZxnzhzdnL/g4vyAMryxezO6d+NlocWjuJgwo4UygOEv3FEQG9w+Mjj5q01mDBmwNd+s2acDzp0bzWRO/LxrskDQkIz7vW3lOwecFix3K0l2iGMvuo1BcnGlG0e7ZYGOaYPOUJWdBijANPDTWGVj/aaVV2Ak0a2pXUvQ1tYAYv2OdFYQkvJG8qvJpEF9Jub4oGnWbFOWnbRKiAHM0sEsysTDQN0GcfjHo3kPqmxi6YsVx8YnMVZS8uh1zeAMnEdwY4Q5D4j+RJ8rCFXbfbcH3DQcdaFQFkLN9u6BY+8d6JTdVeyQXNYeVijdigOTqWUv9hX18+MoX5FizYL8arSF2Rms36SE/xFsS3ZNc0lw4BLewpxrwm2ZnBEgIjMksIKvHIlDBzOhP3KaGrKXq4by+TZopwe3T6JMY6fjo2P2T0p80=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR12MB6806.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(261022105027099003)(261022075727099003)(261026121527099003)(261021121427099003)(3023799007)(18002099003)(22082099003)(261102124527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261102130727099003)(56012099006)(38070700021)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?E00m/xemJnFZGKE2k06B3oxSbNgA3odgW6XO6a4VE8ub/HNLbcktR0YqSkmq?=
 =?us-ascii?Q?lMZei8Bmmnfd68HOU2dVye1BCvr9ZqyW/YttRD0+f1uDZTGuUVfqONqWyYj/?=
 =?us-ascii?Q?x7wkOrAYeMvC7ioHWq42gQOjnRRsijvVvgo9PDX01jy2Tpkouz5dOzdzj7MA?=
 =?us-ascii?Q?ItGLSIESu4F4U97cz2A7BcCarGt9X8D6dNq9sHP+iJ32XzQiQVaOeyopr7kJ?=
 =?us-ascii?Q?WmaKVjo6qUFGFC93LDgicGEFltO6wtCbU2F/RDd98IltGUhmx9bn8Z3KIv6A?=
 =?us-ascii?Q?b8iCbftJuoXV9FUAt6mE8ubz4RyBs0M9UqV+CEMEsCW0zxQRph7Xr7ZFh2Mo?=
 =?us-ascii?Q?BV+cxIIInYEi3AeiEGKkMOicLlUQomNLTCQLb2MlqHFRV8ERl7Fy0UkKnx/i?=
 =?us-ascii?Q?qyughdTY4CTHxIoLU3A8/67ebpun5kJHksa5WelB6HUfNm/94zoQeI28V2k1?=
 =?us-ascii?Q?pZxgmTJNCV0awpAofM+V6pSQGsAfQsnqou/dDJvtMRJfW7WrGCZPLGsgUcod?=
 =?us-ascii?Q?aq4HK3trjFbAvRkXfC61WzhqnvCcDoDWWxXCuNMAV1PkfEuytbU0Z7pCc59E?=
 =?us-ascii?Q?qUJFbsK4JQAu4qZcHHoDwxF/bLpdhdkvcuSruQx1ub7CPO3Tnv2yiWPcKcfp?=
 =?us-ascii?Q?K7GXUA/28iBvEBqpZ+YbEI3w+pnCmvrC4tSDRDi6I4c+o2WTmeV65vZgOwnw?=
 =?us-ascii?Q?7US+pWOc6md67I07fH4DHoDYynjjxncVAKkYRyaMraDG3EYR2Ht0AoStcesW?=
 =?us-ascii?Q?4b18rmunbCZf+nYPqJ9JZsu6PkFU8RXDulZFbQhAnekhlRQvhCJ0hjojQz2g?=
 =?us-ascii?Q?4iX3aQ+lrYL4Ot2m5+rb1CrN+3oh5LxFZt5WLf1f7wllXFmTOJ4HU5rjkNpF?=
 =?us-ascii?Q?Ym6q059R48I/V9VC6LLbkyNPHbymEBzA9fUt2IwjpUCYlCEkJf5TtziRklYb?=
 =?us-ascii?Q?sTtXtWTS7jFeHYekcSsNTy3tolFsSP2wDfyKFB3rNKW3G28rBG3Afjq/EDwL?=
 =?us-ascii?Q?Q+Wu2agPG+20m+hRk083UNVx0GGKP7x07b4JrVIBwQ3wE6a+srHH5xI7y0TI?=
 =?us-ascii?Q?GgI/1Zoah/BT4HdNIPuymxc68N0iYdw+MrKURVaITPBjiLWXPk4aF/hZOO7e?=
 =?us-ascii?Q?DhjTyRQ0ImzUDmhKjIYm/poKy5K2n7lX+MxzD0g872TQo/AW74q/ErfgHUrg?=
 =?us-ascii?Q?Fu4YPXLqJmt6nZ7O58Djq8v3tthxWIgUybbYN3GkHFUMKhbgX/yt9rYz4z6U?=
 =?us-ascii?Q?drHOAiOl3F3HxowZoS1NGNylhjU6/ppXA9s3BpfbCAM9/ToevMt/7t+Zgpvx?=
 =?us-ascii?Q?EqbMXM0G9gawqYLZ5kAzIEKfj0mF81QMjd9maIGz4T1+tGE4vrb1FpualsUf?=
 =?us-ascii?Q?+D3sPp2O6TIfy2XcXgx8ehnlE8ibw1bwgwCrVCG3U7Zepge0v5vmvYwR5+vG?=
 =?us-ascii?Q?230AKvX0k2CeQchIekrBv9ZKrMEyRPEOBDkGBoWlezEZav+Hyaea445VfiVy?=
 =?us-ascii?Q?YGmXGi27CUdle5OfFFWQXzMfWLKP6MV/ojNACPX3CtAyRUpK2oReq0fNWrXd?=
 =?us-ascii?Q?ITIPYDNYGsOK8SXbooyPo59LGurWzixHY+opCR/D2o7NDYF7mwIZhsbsu4QP?=
 =?us-ascii?Q?E9YpvyLSwZYKHGJ4FEJst2AO9KEe3VUvgYW5XT6r2pRo06LSgrR/PYFRklyC?=
 =?us-ascii?Q?BCRiq4uZzSVoLWzEDjMzsoSxYpe9GZkM81Ho5Z00iivDFaaW?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e3418d17-7c7a-4df5-df2d-08df58e38b7b
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 06:37:22.9645
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KX0Me5qFI1dDvJrsawpK38KNmWuK5t8il8YsKwRCJpDvO3+xIlv3s3KdgTcNJRDYNeunxkzf2HC9fzvG0jf5eQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4367



> From: Peter Hilber <peter.hilber@oss.qualcomm.com>
> Sent: 12 December 2026 02:40 AM
>=20
> On Thu, Dec 10, 2026 at 02:36:22AM +0000, Parav Pandit wrote:
> > Hi Peter,
> >
> > > From: Peter Hilber <peter.hilber@oss.qualcomm.com>
> > > Sent: 10 December 2026 12:06 AM
> > >
> > > On Wed, Dec 09, 2026 at 09:45:36AM -0500, Michael S. Tsirkin wrote:
> > > > On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > > > > This series reserves device ID 52 for vendor-specific devices and=
 adds a
> > > > > minimal device specification for them, as suggested in the discus=
sion
> > > > > of the QPSFI device ID [1][2][3][4]. The series supersedes the QP=
SFI
> > > > > patch [1].
> > > > >
> > > > > The Linux DCP display driver series [5], to be updated, is planne=
d as
> > > > > the first user. That driver is intended to be upstreamed.
> >
> > As explained earlier few times, putting non virtio device as virtio dev=
ice is not making any sense to me.
> > Please write up the motivation in the patch on why virtio community sho=
uld take the burden of reviewing vendor specific changes.
> >
> > A proper vendor neutral virtio device should be added.
> > or
> > non virtio spec to stay in its own vendor specific spec.
>=20
> Hi Parav,
>=20
> the idea of having a vendor-specific device is to allow devices which
> are not standardized, without requiring each device to reserve an ID and
> without using unassigned IDs.=20
This explains how the vendor specific id is used.
It does not explains the why part of the question.
User can always use a random unused device id for development purpose.

> Such devices should be able to reuse the
> common, standard parts of Virtio functionality.=20

> Non-standardized devices
> already exist and some have reserved IDs, e.g. NitroSecureModule.
>=20
It was largely a mistake. Typically, the id is reserved with a forward-look=
ing statement that one day, the interface is standardized for which id is r=
eserved.
As opposed to that, a vendor device id is completely opposite to it, indica=
ting one does not want to standardize.

> Individual vendor-specific devices such as DCP would stay out of the
> Virtio spec and not need any review from the Virtio TC.
>=20
Not sure what DCP is. In such case it does not need any inclusion of vendor=
 id in the virtio spec.
My guess is, it is OS specific export symbol problem, where OS drivers may =
want to use some existing code to cook an own device.


If the community does not have any interest in defining type specific exten=
sions,=20
I am not even sure why to use virtio at all for such device?
Is it to use the virtio transport infra? What prevents its usage anyway?
Is it to reuse existing sw drivers?

if this is the motivation, I think this needs a special majority voting as =
community.
and we should cover two aspects.

1. reserved vendor device id with ability to define a specific vendor
For PCI, I believe, its time to shift to the class code already. and we sho=
uld standardize via a class code.
There was offline discussion; will propose here to bring to community feedb=
ack.

2. allow existing devices to perform vendor specific commands in admin queu=
e, CVQ or allow modifying the existing transport structures.
There was proposal few times to improve the current issues around cache eff=
iciencies, dma etc.

It does not make sense to have only vendor extension for new device type.
It got to be all inclusive direction.

> I will add this rationale to the cover letter as well.
>=20
> Thanks for the comment,
>=20
> Peter
