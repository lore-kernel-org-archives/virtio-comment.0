Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441261;
	b=w+i+utvvvnO6dhnPE7Rr8PKJsgCsmW748Vj7nCUVOPVfUrXEe59IIsSlFJ/10abuL264
	 WGy8Q1GViXbb26//Jwo3kdCU7FDv5b2G+wjpb2D+z8JrMS+pjGwNncERnSzzOb2BcBXRw
	 1Mkg95fJOiQ6d/W32oEJv6Q1j/xWYV/5m/csTHzmxZXqGl/bEMacA+H37j2XM6hhqz+rT
	 R9NvZaHc9SloQnsDir6VgyAB/Ub1dpyDDGRSPjEP17/sP8/7OL5zwpT2ntNnhg5Ij4Rm+
	 1ceBKhwr375yqN8J8kBZjoIis6cWtXYhfs2qdaOcYf+wgUi4eLYYWdiCYFJyyI//xWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Emnf26w9qyt60BcOuLJASEcRlvp/pXKrbPaLm7VnJiQ=;
	b=bzhlUEzQ0C8p6G3WiGAQNa6uYQGqm3Yr7C07gwIOkX7evXjBbLY1pH07NVX2tlYr0Bh9
	 7vOcxQhKn+7/fsR4/zAHRY5Q00l9xGrwyQEwlHGdyOyNbIdt4k3BC5w34aE1s2loo70dR
	 HoeiuHAK7IXSsgCbfnaqJTzEZTi6udrPolsOg0GA+2QL93knAimPAUX8A+Iy+b4kv/4it
	 gjlo6v5bdKhKHH57WvYTeZqEhctOZjVr1CPrkXoRiQkvra6JqJvLCggF80ZkhOg4HFOcv
	 3F9pDBH+e9YoX7Not+qPg7t1B7QRQhci4VcSK5jDt0e+nD6GTUkZfboDza20uvgCJyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RyhcQZ+G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="L4OYYd/J";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D0A606A324
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 17:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D0A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RyhcQZ+G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L4OYYd/J
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpN1x3501567
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 17:14:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Emnf26w9qyt60BcOuLJASEcR
	lvp/pXKrbPaLm7VnJiQ=; b=RyhcQZ+GFfn0x+yukYb2ZK//n9g61/BGlvQrTYAa
	Q/hJ+8Ri+Ie/utF4Gq9z2eL5ngstXSkzMKOgDcZaKDEzVMaUFGztiMcm/oVDQdUI
	s9+s9AXpT2BhlgXYjb2jJF3ai0kLIzjgBpkr2qDWluXbS88zUO1UHjeKIlONUm63
	Y768nVgwBj2Jye2AVH+6eXQeb2Z0UAVkXNGgWEsk3CdTW3UyP/BN0u2/0ndsTdNb
	4GuBc4+UVnz9rT5A8qz4/EEwuLMjme+QVoIEFCu8YBCy8ZPE4IVzsXeXfwXEj5t0
	/3n97MSl7ApOioec5cyvUjgePADlJnUBdKV0qJdYnuhvrg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46j27k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 17:14:19 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602c9d9e1aso32379121cf.2
        for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 09:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441259; x=1798046059; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Emnf26w9qyt60BcOuLJASEcRlvp/pXKrbPaLm7VnJiQ=;
        b=L4OYYd/J/RT+BOnYWI24yqRrHpm8PaSTc3dr776/XvMckldOj9gStGmt0dMGOIdsEU
         iY57HaM7dCjThT4N3xMCAcsdAhMi4RphkS9Jc8sAiyrMT4eT3iPz8Cywf1P8Tv6cVCim
         p7hZP7xrIMVwTXxVM2V4jZRDlrT7lx6DEPogQICSoamN4Dp0qfIRxyi7db5PxDxPYh5p
         f6nzFy1baHTi80GVU09K6jMX202KZzk2K8oE0Wh5WnSlih7L11DVbxcUYhLtHH/+EoNp
         81Gh137hSU5XQnhBJkur5FDFPV+/qR9JrDHE909cVVwXZjD8IW/llXXwVRTvPx21gQSf
         OFDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441259; x=1798046059;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Emnf26w9qyt60BcOuLJASEcRlvp/pXKrbPaLm7VnJiQ=;
        b=D6SqtzlFHRBPV/WdHbrIQrJuOZ11I+YnMX3WWNPDHd4iZ2H5+6nyWZY00zu0wRz91+
         rr9ny1yglKkHYFtlnSPy66lujRSL4qrDFDtbFXeK1DMq0DBclAqaq4dX7uvlY9TiYs6t
         Fch2vJ/yQFuSurc5OQq/L3ScMeWfO8A60Vw9BIbgzDxBnXODp94ZH6rFS6rsLScbSfZn
         bZtvJ3JMqo8E8thSK8TWFKBNxM1Pkt3yi7t3sa8jjM6k8Uzt0aDNONgxnpPwHbYJ8g4m
         T3q+TlHlI35iljN7pufv7Ymwly3T0gSn40nF8bsRl672+4BBDKfFRQt7zvxy4dDZl4TN
         yvqQ==
X-Forwarded-Encrypted: i=1; AL+hErEcSe4wGTeZh98aEamewa8JaAmUWXckLfd/p3zxyNbEZNK3uJ5Ec5PssSTHic7kky83geQufwvmM0wNvsu/Fg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEIBRAQ4uMakGXQjvTOlQF8E88kGMjxdjLBoRxWb/TUfOVO5RET
	J5/6XPzNtQFx0TDr35xajUwpGL3ILbPZZkhU5VfI62J0Iq3d11Qabc0gsUGoS5vHXCaBER+NvjQ
	eExh62eivr9oRQMxWTrnxMkJ2qPGp4aAccLWDilnDGRH6JY8/bu4WxZBZa990roDaf6Tn5A==
X-Gm-Gg: AZFdTZdJiLZxYViqXKUkg2zU78uWlxFFti/xwcJ8Pe+wHi856jDuPxsk5Iz0akIGa9S
	wjSXMNh/XZYFj1SD7GGq4y1wtFYfhdWTJ4H5TrUx9DWQjhLIw5Y/k5YFA62E+5u2aQ9qIPnhhJX
	Yo56um8talT0hDfvTbiHbpLvz157j1XVOPfm/xdjYDnnofmj3j0SVDatIpaFJIISjv3YCYtXiUm
	1x+kb1DV7mCh0R0CB5gBNPIfOycH6KwLuLd5r6pGumyVaLCOjI3EOpeM3rMuGqaFd9PANxAJRFM
	Q7XIRqJ9J3PboVpR/Eg9jSuNFI8Qh/Sy5/bxrH5dWhnQ5LtSukd8/AIsO4C2FpIkDpScVAWALKo
	iNx0XhQrl6YGypX+P1rxS8bar+VvTm2B8ARV3A2yoL74/MKLR5ryUXuH6mFjorA3492BGKbWvWq
	cgYvJDfC6Xf10+qcN0LTs=
X-Received: by 2002:a05:622a:393:b0:536:55c7:a1d7 with SMTP id d75a77b69052e-5604000897fmr53325601cf.54.1797441259161;
        Wed, 16 Dec 2026 09:14:19 -0800 (PST)
X-Received: by 2002:a05:622a:393:b0:536:55c7:a1d7 with SMTP id d75a77b69052e-5604000897fmr53324961cf.54.1797441258710;
        Wed, 16 Dec 2026 09:14:18 -0800 (PST)
Received: from QCOM-LDTZRie9bq.na.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f3desm2071414a12.26.2026.12.16.09.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:14:17 -0800 (PST)
Date: Wed, 16 Dec 2026 18:14:16 +0100
From: Peter Hilber <peter.hilber@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, virtio-comment@lists.linux.dev,
        "Michael S . Tsirkin" <mst@redhat.com>,
        Cornelia Huck <cohuck@redhat.com>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
        Parav Pandit <parav@nvidia.com>,
        Matti Moell <matti.moell@oss.qualcomm.com>,
        Jan Kiszka <jan.kiszka@siemens.com>,
        Trilok Soni <trilok.soni@oss.qualcomm.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] Add vendor-specific device
Message-ID: <ayK-9VFJJnvEhxoF@QCOM-LDTZRie9bq.na.qualcomm.com>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209211224.GB82825@shajnocz.csb>
 <axp6HoPmvBaWgfHc@QCOM-LDTZRie9bq.na.qualcomm.com>
 <20261211213841.GA813336@shajnocz.csb>
 <ayJjOYF0QyWtAF4q@QCOM-LDTZRie9bq.na.qualcomm.com>
 <CAO9ioeXyvMjK76PUx1pUs99AXYANFD9nxKy4oVVM5js6a5ym4g@mail.gmail.com>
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
In-Reply-To: <CAO9ioeXyvMjK76PUx1pUs99AXYANFD9nxKy4oVVM5js6a5ym4g@mail.gmail.com>
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22c6ec cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4xd2rCBbX8Q-bRswiW4A:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: mTrEvIdkSJD0LU0t6opgEDYBULdzJdAC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX42DR1++FKMOy
 r+BETzzQbImleJihXlA2sM4YgSvrzy2JqlZUHD3O987bzE20pfPkTVVxQuDDm1Klb+fBuLRef/M
 eZ0SyXmcI+yybsWjPi3Pn62lnITnV5o=
X-Proofpoint-ORIG-GUID: mTrEvIdkSJD0LU0t6opgEDYBULdzJdAC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX9vqOicyZJh3w
 cE9cMnZTiJ3RynHAmDTlyyUTQtl/NiU0ZfKQ4m1TReKQVIDI4YIc0V1vEgZZe0x3mjbelRtTe9+
 N5JKiEzV5SKh/FjV4Q3Su8CJlbxO/3lkaqEdWRL+5tZX5WYrOjO7WQKfFNyY+/4Jc3ADgWxiyHj
 IDY00agxAKIUB6kyG+kV3jDC4vBYqSDoBjvW6vd7Q3njWtKPxZ+9LCNQZJp6PR6aiti5frG97ej
 xWh9I3rslbUoMUM8Zz0SRjR5BTdjOIWLXaEnrr0Iv4zwU3D9zcoJWd8dC4vf0SdU0kv5ekaPRSR
 bNpKfJ64mFUiTXpYgWIPCl9EXb6rbwTXqZRcrGF0403XK+xN5CpqSxt6M/+BY01vpxim5E2KxP5
 T02Bcfowkv8+37itQLc6WNg8YD8tbnu/uqgRybqXqdbFPrgpmf0Vuk5PdNHDYjC5BQfd9/35/GW
 JpswKL78eSNteyJVBMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160068

On Wed, Dec 16, 2026 at 05:44:27PM +0200, Dmitry Baryshkov wrote:
> On Wed, 16 Dec 2026 at 17:40, Peter Hilber
> <peter.hilber@oss.qualcomm.com> wrote:
> >
> > On Fri, Dec 11, 2026 at 04:38:41PM -0500, Stefan Hajnoczi wrote:
> > > On Fri, Dec 11, 2026 at 10:06:32PM +0100, Peter Hilber wrote:
> > > > On Wed, Dec 09, 2026 at 04:12:24PM -0500, Stefan Hajnoczi wrote:
> > > > > On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > > > > I'm not against the approach in this patch, but it's a middle ground
> > > > > between the an in-band identification mechanism and a completely
> > > > > out-of-band approach, so it would be helpful if you could explain why
> > > > > the approach in this patch should be chosen.
> > > > >
> > > >
> > > > The original intent was to keep open the possibility of using a UUID in
> > > > the configuration space for identification. But as written above, I
> > > > think it might be more acceptable to use only existing in-band
> > > > information, the Subsystem Vendor ID.
> > >
> > > I'm glad you're investigating in-band options. That is where I hope this
> > > will land. IMO the advantage of in-band identification is that it
> > > eliminates the risk of problems when multiple vendor-specific devices
> > > have their own probing mechanisms, which may not play well with each
> > > other. It would be nice to have a standardized way of doing that.
> > >
> > > Stefan
> > >
> >
> > I can add requirements on exposing and matching the Subsystem Vendor ID
> > for the MMIO and PCI transports (where the ID exists), assuming that is
> > not considered too prescriptive on the "platform specific" behavior.
> 
> This would mean that here can be only one "custom" device per each
> PCI-ID Vendor. I think that might be too tight.
> 
> If we are going to define a "vendor" / "underspecified" /
> "experimental' / etc. device, please, let's define a useful extension
> mechanism straight from the beginning. The UUIDs sounds like like a
> "least evil" compromise.

In my understanding, Michael doesn't want this in the spec [1]:

> All we care about if a vendor specific driver was found or not.
> If the vendor wants to go wild and try a complex driver
> that pokes at config space then loads pieces, its not our business.

So the UUID mechanism might still be used in the vendor driver, but not
in the spec. Or a platform specific mechanism such as device tree or PCI
Subsystem Device ID matching (?) may be used.

[1] https://lore.kernel.org/virtio-comment/20261213042750-mutt-send-email-mst@kernel.org/
