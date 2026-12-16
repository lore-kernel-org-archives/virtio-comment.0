Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435554;
	b=QCSLX5NhOSu2BB7y290U8VMUueudLmXk+6AdynaNEtQGMa9jVWoeg3BJss7w2C+pRLBJ
	 lvz/1s8Cw2WDk8ccL9KYvhQtsJJUmUxgEAQsIds8rlGEiNMBviIRiFk2/KfChH64Mi+B5
	 pbRkH5pWUL0pazaYon2Nvgeb806eq+8Z/otXEVYHm9VkxdtmAq07l7FnyL3IcSgSPGlVM
	 5YNm+y+p0kPUwHDuklWv8/k9CBeFXpNpI6esRvbrQyKmq6UyIlBlzJ+Bgf+Sg0O9rfNpa
	 0wHb3aPtDnY/U0BUgUPGYiGVO0Kl7g9VxedgU7OMJwcSjA0GPXTjnMNNySUd0JmIWRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435554;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BuXYRKWA72/NusjQaX7dYVuE/kKVLquKnaoeWrCpdX4=;
	b=SGK/NqzHTO5HsfNwQPR659umo94gGEVm6zTzwMk2x0ljiF9oZrYU3V/BXmELHcxrXZ9l
	 R2ZRs4RkDBnyFB5AR7SsXAspMT90eQ4EZ1+DP5nizHkkxZEqZ6XSfYZqtosLMncL1Q5eq
	 kc46j7KWXePhO960KV1R5iNjekFAx7nW9hePBejRpFCYV5CqHpvoKpa+db9fg6YCBdaUO
	 FoCNXQ27CGKx30/ieHIYs7ZafLSQePsmLHhQzElydyWGcXSJM/MMaj4OfZSHukgxn10tP
	 A2/b1SFhkBTZAIwbI+Ll76bL3zFNAVmoBhUkEHYtYKX3QF9DBXmbT7LZEAESm0RfiOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o7zbEZUW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OGhpMjle;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2458F606A31D
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 15:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2458F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o7zbEZUW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OGhpMjle
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbgAO900169
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 15:39:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=BuXYRKWA72/NusjQaX7dYVuE
	/kKVLquKnaoeWrCpdX4=; b=o7zbEZUWd42oygDqyxoKKBwTdeCtKoM7hGeiUIpo
	d18s73DVA5Egaj3z1YSndSp3jJ+81uETeI5GS2MVgPFiXmskp5BjQ1XfCCkbaLya
	hK+3avRPW2YvbGzojMVj18dNK+Y2K2pfXX1rNe3qObdPzUj0CP41PpvqBU54WXTU
	SJTPxNiklJXTC2xrMD0SZ94Xlic2H/7M1R8j6KbKblVxoCMdn9ptyxiAwMcIcPXI
	dT8oATyVye1V4kQ6EBuaBSmvUjbCdVctLTeq5wrO2gablTNkDd2TOrpDdz9c4ZRM
	7N9ic1uQsdc+SAC87VxWHV7meDCQSSm/Ssk/oZRKoUIqHQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1thbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 15:39:12 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eae7c48b3so28794361cf.3
        for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 07:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435552; x=1798040352; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BuXYRKWA72/NusjQaX7dYVuE/kKVLquKnaoeWrCpdX4=;
        b=OGhpMjleDIslgtwLOW3gUhnZIF9mv8cM2nc9pe6r6RCR31xKEENPYnhFyUBAPcp+Ux
         6hCwKZvuCWeI+UBGh8TSwpOfFRgGVg/yODGEWgTiCynRxVQljkHjTrbN7b/Na21tuGqD
         Hyp+LZMhhURCNcSFk822u4OFEjAzKC15lHNu9k/LSZVBTKLUWsE4OrMSsXNYF2SQb9D/
         Lxs+iB20q3nsoU5EZQcOZ7U5D5qeLR/2p+9IsW/9rJyw7a5XBnyn+vgHJCyzUt0XRro8
         jEWL7RuiFFw+9Bir04iDZdh3EtSWbzZUP41cTrWMePzHV1AHAy3mOKw5Cgiz4KTdrMdd
         1Eow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435552; x=1798040352;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BuXYRKWA72/NusjQaX7dYVuE/kKVLquKnaoeWrCpdX4=;
        b=Zh5y1EQcrd2ahHP4WtRNQeQGR/gWFPPy/yCfp+CIE+Vh4XYV50WtwGheveJgZ+ND3v
         ykR8YXmbZ5CzfbbtN41EhwQiDLWemk4wGnaIlKwlWOxjvTXMVMZwv75I24cJLlJDyWsl
         AswnWh/kTlHLyDSno6T+nQ5KXDaACCnw3NqAmK+w8w11azOw5yhB64mKaYX+YdEptiPZ
         Ar4F9N9m4jYindyS03ODOvXncnmpD9QlQ6kDerlOYJVxmqQ12uAPsJhCbysmAONULfKo
         91gHCOcciwaTIcf7T7pcIsGrUXuDIwHxxSwnR97uCaOgQM/Dv9M2g/EXACE/8RYuhRON
         v0Hw==
X-Gm-Message-State: AB4q+uFjBVOG9M6F8UtNHlbdQgepjhoJeWg4seCRKcffWKHwht1S3h2F
	gUisVfcSpS8U+Cjqm4EbpV9dZuAOvBnmP3mJc6u8IDlBQPBVTfBNR1FFTadQKfGekWAgIK043OD
	iXl4t7FOMhOy5KeyV2Fl7XJfNka+6zAfUwIXwue02jGosBPBtsTD/Me7fOSYNiuEU4wV+bg==
X-Gm-Gg: AZFdTZe1T0gxZ2mVMwBZReU+E8pMGZGQRkzV38wkI1DdWMESjP2WNSVqIsSNG/5vIPN
	5yltnFVSNjJBmvenAUQGxCIfO0GRTLQbW2O90JbTpnRUJz0ImWJoavMnl3ei455uNblvgGr3K4E
	iUSBij/geQyamipjiUWqXu1+Mzd5SaDhQ85tmqquwX85XmEMi8/h6PBDG8vU3dQgx+/hj6hlud7
	zoiOhcKSgqU3uYGY/V2gQ7GERo5vEYdpRkk52e/+33CedNDrc9lWrj/vWKYFL8joAZfDfvv1wJ1
	u0L75uSletjEppYbXEqRuEXVcsweThAHByGPQgMeifpR/F+mdbtdC3G6l67F3eMsD41rzpTRz+a
	a1rq9gBVLFHc62POs7rwEkF+dMbh0U+FfA1Ufhr3I8U70pxsCA4IOhZOQu//ty+uPRwbngPOnmH
	7wqVQNCh1FQ4xJx4N29CU=
X-Received: by 2002:a05:622a:5cb:b0:560:260d:cb9 with SMTP id d75a77b69052e-5603ff88930mr45294181cf.47.1797435552380;
        Wed, 16 Dec 2026 07:39:12 -0800 (PST)
X-Received: by 2002:a05:622a:5cb:b0:560:260d:cb9 with SMTP id d75a77b69052e-5603ff88930mr45293691cf.47.1797435551868;
        Wed, 16 Dec 2026 07:39:11 -0800 (PST)
Received: from QCOM-LDTZRie9bq.na.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a1csm90285766b.44.2026.12.16.07.39.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:39:11 -0800 (PST)
Date: Wed, 16 Dec 2026 16:39:10 +0100
From: Peter Hilber <peter.hilber@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: virtio-comment@lists.linux.dev, Cornelia Huck <cohuck@redhat.com>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
        Parav Pandit <parav@nvidia.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Matti Moell <matti.moell@oss.qualcomm.com>,
        Jan Kiszka <jan.kiszka@siemens.com>,
        Stefan Hajnoczi <stefanha@redhat.com>,
        Trilok Soni <trilok.soni@oss.qualcomm.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] Add vendor-specific device
Message-ID: <ayJpqqXo4dSuy4aK@QCOM-LDTZRie9bq.na.qualcomm.com>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209094445-mutt-send-email-mst@kernel.org>
 <axmD1uI882pcIQFJ@QCOM-LDTZRie9bq.na.qualcomm.com>
 <20261213042750-mutt-send-email-mst@kernel.org>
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
In-Reply-To: <20261213042750-mutt-send-email-mst@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX3ZT0aPKEDabu
 A6jHjpkhWuN8MAzw0fracL0FRnJSUGkuWbFpkA7xKSQQwaMgaHZkXodSsVNYyUPDueh3GA2xZhJ
 cttRE3LUPwvtSbd0cJ/Zs2SjDEtJRl+ucpmb+UHFWnwrbZP5/BuMCQNj8/56YfQF9a0fH6svG1b
 jpA96/y51TtiELxa6KjEu/0Ys7dM/n+jQxSFfm5Bf+BWoQnmViR5x4wIp9jpLCx0mgUMNsrWnE0
 rye4boymZq2jVQK5YrVwCWfU7cU2bFNi5zs63ASl3VPOD1Kamh+Ebjzx1iqAIsQaMSdacUaPXKu
 sLd2CBqkVkURaKPaM6RVE13+kx+Ph7l49JnNtd6nfCmFOOLh4Y4coKEyoMUDVpS3GS71twPU9vw
 4SswCcHtEb+Ymt3/Nxs/SKnsqgBLGLnlGhAkyNisWbcjvqcY6xgIVipKVNHVXY5y0yXzfSeNKyk
 kC85FfWihfIqePZsIcQ==
X-Proofpoint-ORIG-GUID: a4mv4thB9JIe6B4obuPijTjZH-aq10B7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfXxPgwzehKjaXJ
 wNZ5jvkPCHq4uicUoHZXESYJXeirpYw37SEfoaFSUD2pQVZIJwa1qi+Os8qdarKMgBVAjCCJS3A
 WIktufLyqzWHJMAQv2zNR98nr5jla64=
X-Proofpoint-GUID: a4mv4thB9JIe6B4obuPijTjZH-aq10B7
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22b0a1 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=zwdfPZnuaKwC4wQjUiYA:9 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160062

On Sun, Dec 13, 2026 at 04:36:08AM -0500, Michael S. Tsirkin wrote:
> On Wed, Dec 09, 2026 at 07:35:35PM +0100, Peter Hilber wrote:
> > On Wed, Dec 09, 2026 at 09:45:36AM -0500, Michael S. Tsirkin wrote:
> > > On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > > > Requiring the identification only before FEATURES_OK allows for generic
> > > > code, such as the Linux virtio core, which currently resets the device
> > > > and sets the ACKNOWLEDGE status bit before matching a driver. Unlike in
> > > > [4], the normative statement addresses the driver rather than the
> > > > platform, as the platform is not a conformance target.
> > > 
> > > So why not DRIVER? Seems more logical.
> > > 
> > 
> > I would prefer FEATURES_OK, which would give more flexibility to the
> > driver. After setting DRIVER, the driver can read the configuration
> > space. This would make it easier to distinguish vendor-specific devices
> > from the same vendor using in-band information.
> 
> 
> There is some confusion here.
> 
> That's all vendor specific stuff.
> 
> 
> Please stop trying to specify how vendor specific stuff works
> the whole point is to leave this alone.
> 
> All we care about if a vendor specific driver was found or not.
> If the vendor wants to go wild and try a complex driver
> that pokes at config space then loads pieces, its not our business.
> 

OK.

> > 
> > Drivers of other vendors can be kept away from the device by
> > platform-specific means, such as matching on the transport vendor ID.
> 
> 
> But the device wants to know if a driver was matched. this is what
> DRIVER is for.

OK. I will require identification before setting the DRIVER status bit.
