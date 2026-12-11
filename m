Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023399;
	b=Dz2I/aUp8iDj5j70f2YygyPuN78saVxyzvgVGYLEZERoIDt724atfJ1RpzJa9+FZ6K2S
	 gl96NL2pFTuhMmPMCGjhpDT4WD2e8Lo0Jt3a9+IKML9MY+JdMGyOkB1JMQfX4RPF+y0U7
	 ZPbiDDPNc/OGzMZBLQvPOIOH1XGgypOB36zWO926LN2BTAq8DlCIDhCVWwkyZD4D3ALpJ
	 H3FALX7g9DD3Z54NFgETdKokr5QhjmJOMFK+tgDKoVFxsigOuMhdhUcIyeoO9U2pTlFQN
	 3fmk/R3eVwMpIKQwf6sIS8F7tBPwOgE9KrGUJRADmY6tP8YtXA/D3PHa6GOC3iX1Inw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023399;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KfKEmITuPP6RswHUiMTvXgRSKY6qT2JRnOiAu8+E83I=;
	b=cgW2k4hmNOOwQF0Ndsq0Wi0bDNermNSbgQKVS+Zhev2GynDe9PhnyvQ6DTT6Dv4Gqc3j
	 j1pJ7J8PwezQvrDocsnc5Y+sIvh8ZeYzNlz9TfoYjUuOyLG1+pMXXGH2OcnqkL+DTGrB9
	 /tE0RCvtGsljhcAmg/ty+8xEZzIIvs0lin+7Pw6S371st7ZtLUqlLANqg3a3ktdWTu99D
	 eGQJvtRjWH1HBvKYJuDSQOvRC8tFjWz5nFxAVkRpyowsVExrMgIQ1SuQGmaAUvnPqB2Yb
	 2K5lqwyEz7ZBTaMQmhR8Cvo/SKCCC1sd4iWdwcukFANUHvuFRgo/5yMOw1/YKT+AyZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i0xjBesl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fB48DQSo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C30606A329
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 21:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8C30606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i0xjBesl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fB48DQSo
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBK7gqv2419555
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 21:09:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=KfKEmITuPP6RswHUiMTvXgRS
	KY6qT2JRnOiAu8+E83I=; b=i0xjBesl2svZGHVkgwp2K/xpJJYAq5rxvD9do+qA
	CDkO5pBq8UFIwkE/xmCdG+1TVT9WbZRF/ngwbUS24v+Lc/V7LO5Nn00fecKVUgIY
	FKZiwQ3hLg1lr+jEQw91EpJRE5cB4k70xvBz2URbMci1YdGUH5+d1kypiNi4nrEb
	gOJYyFhmSx4WswsbgzNOFaFo9wf6aPCWZl2F4bkiW5blh/oEj79hLKLMhzv6Jp/Z
	ypqBLvxDBnCNPlDXkSUZD95AGCLuO6RaxoJ0VSfmmiEdPwif9878xuPTiJzYAPTf
	Kwm9nbbcb+9hcOX093cVeacBqgYH8GF8zq6YdFm4geXE3w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8nrv18-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 21:09:57 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d7544d113so27729891cf.1
        for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 13:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797023396; x=1797628196; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KfKEmITuPP6RswHUiMTvXgRSKY6qT2JRnOiAu8+E83I=;
        b=fB48DQSoeWx47gfr1zThvvL5FYTzUjwjx60KMXPHrSguX6UfBI6n/gNem7KExhY2F+
         tUS4vKb6+nzuikCVRb6VwDMufHPpQ0kSqpoO0DMbgTPoDp8ztRfZFvOHc2mRrsHlIKJD
         yPL5CYUOrXzppIgpAWnIUlhAbaugi//T+e6oSpJW3JTR4Eq6dDgw1FdgAKDehYZ00zOL
         1A3WZ2EU96heTGKV+oaMPEirwdP4/ZcBjuYzkKolIw4B3zUfZgTqoci/8/Vklw/Udq8y
         iwE289vXTRi3dTS6RsS3K2Lqu+xTkXfXHieM4sOqPULHB+gCqUzefZAL532wfcjwDBiT
         Lh5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023396; x=1797628196;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KfKEmITuPP6RswHUiMTvXgRSKY6qT2JRnOiAu8+E83I=;
        b=esPz2lEUTSLAgiN4HPucr4F90g/KF2pSTtU+z3Sf/PkY/GC74ymebjhcSzFlB/2FON
         PqLn1AtQYI5ktylRv2Nt3/n6jVIW8mjRGI3m31M4/TgHVLOHg/2K1rJEheW65c0Qe0kF
         v7vg2GAml8lhRfFfooOnBulFpmEl2wvIWHT/rslEZkav7m1Vx22L21BFTDlEwur5kWHA
         08Mba6ZRs5EpISlq8YLLjc85H06YCD4P/0Q/DgNT3JTcbE2pOarKohSKPKEXQszSTqXK
         sqNc4OBQaq5v/nsemZXNkj+qga5mMKSYk9xfjvhJuMinx3D3xD6rdHVbXzEvp4oIoG0M
         QS5A==
X-Forwarded-Encrypted: i=1; AL+hErFCge68hX10DFbuOhKR2BF3wOItLcmhBBjbeosbFj9zudbDapH8KVoX/uyJipzxsj/X2PSTmXk6Zhe0JVmeNA==@lists.linux.dev
X-Gm-Message-State: APuU4Z85HebWke9YBEHBPYJ0QQzNhQZ+U95Wptead+D6RpfhjSKjR8w6
	osDDCy0O9UmxxRqugNCfZzD8Ub3xif0fzxRYMvlBctEW2ICsY0SjBfKjD1EdcwAw7evpyavZTTv
	xhp8METZZCN/M7RNi134afwvLBEtyx5Co9tnDH8WfadV5zRLxijR0n+Z52r7Cns3z9xD2vQ==
X-Gm-Gg: AZFdTZfenFLPVEPiaaBJMnDvnR3TQcTyAysCAuxiLjB5kbgYTUIhJ2fvVBZ8e9dzXGs
	GNM2ngZac7MiAVVeskW2qxiCxjV/64/MdHCy+SLsjlFK1HGyVbbYLA/XWTn8d8j8G0H/HqVymO2
	PchIJ3ZgwzqCCcl9SSxIPYTDt5CtA9kv1Cu8getK4huYoSpbC2DG8TW5jdDTtwojGhH17HXTYga
	OwOTAwwtle3jaEM7jVz5mv8XouWzjGZ98BhGt0LROnnLNidJJjQ0JYwmFBSo42F3SDqTA8RttTp
	ZBW0iad8gmwSTgn5v175S+eJSdWU26+HGDmp8HsbexfXhCTIVshKIq75l+apbPWTPgUkztQLhPT
	dPSopjQMiPYIabCZZj3JTqop4ughYlne0Nq3+vVdDwx6fMppCnKJaZxSDTHwpFbIw+0/+trEsqf
	RPmwVkxV4m
X-Received: by 2002:a05:622a:a881:b0:55e:486a:e391 with SMTP id d75a77b69052e-55e991132bfmr69092981cf.72.1797023396294;
        Fri, 11 Dec 2026 13:09:56 -0800 (PST)
X-Received: by 2002:a05:622a:a881:b0:55e:486a:e391 with SMTP id d75a77b69052e-55e991132bfmr69092481cf.72.1797023395652;
        Fri, 11 Dec 2026 13:09:55 -0800 (PST)
Received: from QCOM-LDTZRie9bq.na.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d096f0c7sm126218566b.34.2026.12.11.13.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:09:54 -0800 (PST)
Date: Fri, 11 Dec 2026 22:09:53 +0100
From: Peter Hilber <peter.hilber@oss.qualcomm.com>
To: Parav Pandit <parav@nvidia.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
        "virtio-comment@lists.linux.dev" <virtio-comment@lists.linux.dev>,
        Cornelia Huck <cohuck@redhat.com>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Matti Moell <matti.moell@oss.qualcomm.com>,
        Jan Kiszka <jan.kiszka@siemens.com>,
        Stefan Hajnoczi <stefanha@redhat.com>,
        Trilok Soni <trilok.soni@oss.qualcomm.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] Add vendor-specific device
Message-ID: <axrGIx3pEgAW7OMY@QCOM-LDTZRie9bq.na.qualcomm.com>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209094445-mutt-send-email-mst@kernel.org>
 <axmD1uI882pcIQFJ@QCOM-LDTZRie9bq.na.qualcomm.com>
 <SJ0PR12MB6806E743C3319FEB8D231E59DC542@SJ0PR12MB6806.namprd12.prod.outlook.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <SJ0PR12MB6806E743C3319FEB8D231E59DC542@SJ0PR12MB6806.namprd12.prod.outlook.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4NCBTYWx0ZWRfX/JxxozOpBKA9
 WyDCGtS1QdeX5Xy9/z0ffRek+8jJdKm3zYyg6PQOoftR4OMUMiKeMkrpjgirNXvKPBg5KDwroFH
 ks4tEGV9PmU4fFd3LAtptzEGwh1dI4c=
X-Authority-Analysis: v=2.4 cv=L5+I0OT8 c=1 sm=1 tr=0 ts=6b1c66a5 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=gl3PRb1C_P_0wN5laRgA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: fINsOQ01H-oVj_ifTUrVCjshHXQUQGbj
X-Proofpoint-ORIG-GUID: fINsOQ01H-oVj_ifTUrVCjshHXQUQGbj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4NCBTYWx0ZWRfX4jZ0AJ8UTYJD
 EZ4sn4NR7oc37/nSUjCKoWJbjAbJnOeujG7GwJEhDItQLwPPh5akibjOExF9egRCBLNhmlFr9rH
 h8C4lJWF3GLsbw/tbmkEjBAIQm5eZEfjx/Zf83RR05JTq9FjM+AtuQ/sHFO3JsU4SNgEg79c3PT
 3jmdbcK9dWOnv3YEMuz+gVJkCEY7RgME4xpLDAGW+WokSNaCqivRNhYHpXulJypEvavfeM5MqI9
 9m6TNzEkNXcgUhdtVopFGakQ471t4WCGyAHTPN3jA3CSC7BUbLdJa8jFl5Xz6y6/foUqmO8OjiT
 +BMNKSYj5ggB5MByTnUvjrgFyXgM38WIwILvUhH5531+Z9KK//Ymp27xkyVGbDntY6ydGEBv+1U
 AZbLq+a8vKn/LJCE25AcqDQkZtBGNaBys8E4YtKRwoJThwpul05HMdVHTWEKknkCBewEz0IEvTT
 Amc0vG0AiXV44wINImA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110084

On Thu, Dec 10, 2026 at 02:36:22AM +0000, Parav Pandit wrote:
> Hi Peter,
> 
> > From: Peter Hilber <peter.hilber@oss.qualcomm.com>
> > Sent: 10 December 2026 12:06 AM
> > 
> > On Wed, Dec 09, 2026 at 09:45:36AM -0500, Michael S. Tsirkin wrote:
> > > On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > > > This series reserves device ID 52 for vendor-specific devices and adds a
> > > > minimal device specification for them, as suggested in the discussion
> > > > of the QPSFI device ID [1][2][3][4]. The series supersedes the QPSFI
> > > > patch [1].
> > > >
> > > > The Linux DCP display driver series [5], to be updated, is planned as
> > > > the first user. That driver is intended to be upstreamed.
> 
> As explained earlier few times, putting non virtio device as virtio device is not making any sense to me.
> Please write up the motivation in the patch on why virtio community should take the burden of reviewing vendor specific changes.
> 
> A proper vendor neutral virtio device should be added.
> or 
> non virtio spec to stay in its own vendor specific spec.

Hi Parav,

the idea of having a vendor-specific device is to allow devices which
are not standardized, without requiring each device to reserve an ID and
without using unassigned IDs. Such devices should be able to reuse the
common, standard parts of Virtio functionality. Non-standardized devices
already exist and some have reserved IDs, e.g. NitroSecureModule.

Individual vendor-specific devices such as DCP would stay out of the
Virtio spec and not need any review from the Virtio TC.

I will add this rationale to the cover letter as well.

Thanks for the comment,

Peter
