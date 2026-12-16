Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435704;
	b=b/Zw1BN5ba9Dy2ZW68JFXo+5xe3uLIthMNVHSWL6+gmGFELMn/MR9hQxEQggSw6nGcm8
	 IhUftibH7EtHMRnfZg7iuF9VtJ6D2m5a4DE+V0i8T3SD37gUCrDzREcpMmZcZuAlsOc5D
	 qysWSxFcDtrkGvNQBVLPdQbiIL+inqk63OsKPe+FMM9HGZ0QwcULWE8UlPup0IrRtUQEz
	 R89svxg2igdYb6wvF46gPLc2wghFV6Ec+t0tp/YTSNhlvhfMJ56X4YFCS9krWXYeSWhwG
	 L9VGXPMjnAnHUAXg8ZFACyAyhGZYSByIuBfJ4sXL0+EZDh3atUECiRx0roulUiLRKHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JzWJbMdGhEdwUwIvWoBJb0V36RnfTcHYWzVcQadN4g0=;
	b=bU+66bu7xylcCNZJiC93laPbhenQtL7mXa1QrIUMuFMDhE2IFj0Ynfgv6pKXE0RmkyO0
	 3zBvykRGOO7KpKhimGkKpAVBalEgPUCcnEntYOuRaaqbtOMkddQsyD+L2SjR9vdZCSzNM
	 6V6+DXBzyxIn9W2cLDsRx43NwrsWemGmYJJdhNMVOMz67V4jsMAZVfHdwnmLEQLnKBwWf
	 anG8HugtxK7sM+cIqGTetIyxKu0PsDwLd35qv1opmZTM4nSKkdUKCDCXODGOfJCx2wUQo
	 RWNZ+svN23OSioktAclPdLdaIfcOQVeDSdhixUwL55yF9PJ6JsjNa8mszoKhMBpXSlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7EPZUWQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PV7NpwEl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE62D606A31D
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 15:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE62D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7EPZUWQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PV7NpwEl
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbF9g3506340
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 15:41:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=JzWJbMdGhEdwUwIvWoBJb0V3
	6RnfTcHYWzVcQadN4g0=; b=I7EPZUWQcNxwDWWSlnD9I63uWgg7IyeWK+5TIFRH
	DkLy28UclcQkJKf0ycFtCTrvSAMi7F5NlB4iJBdPuOWaxMFXNK6AJBmu7Vq0ThtT
	5cEuJdtVOldKibJ9NPG5Egav4+7AdPCZym8qO3Wwtc5XjCwh10FUgXCRJkjGndF+
	Xf1wJyyODZO6jdICXhZn43Hi4wuIFCu8pnsJT5pKKsazYhobDqZli2kqurEgWbPq
	6vDDkF2KzENz010Dc2hdl6bJ5Bg7eWwDzJiI06FLHNvBsKM8iEuqd6jaEiYJIkIO
	W2H6VmESCem5olUCM/NKBH+YV+VVvB1+bTpZDSXJ62KzdA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7upj9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 15:41:42 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536720195ebso8843361cf.1
        for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 07:41:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435702; x=1798040502; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JzWJbMdGhEdwUwIvWoBJb0V36RnfTcHYWzVcQadN4g0=;
        b=PV7NpwEldj/+vGsQm1UckbQwRmKpDjb2jEJD6z9Usc07PW+9bl/2tg58lFBBdjhTVq
         wH+f6VniZu79Fu5/VJs5m1gOCEEHvKhrZGP5OMF0ot+gDsPBtohDPE4aIyPK+xWWx+P5
         U3bfAzvATSAThIT4A8TpdKRNg+cgTkiDeOobJiqQ9ojmJbNG7KqRLR2jXIGWBFtS+GgW
         Hzvs+mvvPMU6QUgwPQiV7r6jQW8aGAap/eoQcV4KKhfwhDO7y3t7FvWIHOURiLoVV/vR
         Npw3/lfH7+jCv2tOs97p9nVHVSnd0CDCiHnBo4KOEomfpzxqWZOr3TaCOMyG0VZcOw8E
         zxcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435702; x=1798040502;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JzWJbMdGhEdwUwIvWoBJb0V36RnfTcHYWzVcQadN4g0=;
        b=BqAGRbVbA/lyIK4Bf09NIeVBncNzORKO5eGcS+5WCXpReo1fERd0qshKz+3yBQqdZI
         2onre6szvkqls5bOKtjDqYodtbYwKwdD8X5ijHhg0TcrpXKv5toCl83iy0tUmKLOWK+y
         RZbib174pTvoNJm3rIuLILZaOZsLZWXQKQqtQ1T90L53glFypKE7RaEk/B3CcuBR3Uxj
         EmuvRuunjmMKDIya/RqDrUZ6mGVxBabJIKz3AA0VHTiiWprjzxKj+f8zkAOgS0nCn+vR
         L/S0DfG7WnvDeF4I3xUb4ya/HzN16woQDlaq0tVASWOYZl84UjLujI1dtcToMqj0dEVT
         rHQw==
X-Forwarded-Encrypted: i=1; AL+hErHaQfamRWaA4hgwxDqrLuHW30AFq4slb06sFC0VbJ8/aVML3E6h7XKeEGHkd+Ov7mLvs08aN9k9aiO/2oelew==@lists.linux.dev
X-Gm-Message-State: AB4q+uH13PAf5KO+lGoUwsJW+CcjBcPdHhp0c1pSDTLubPX3qsBbih/l
	jubOR9uXLkftetYMes846erPZ7MXvVSr3J0uzfjBthuwSO/WK9cgMcrR74/bsolUfUabtPzy1B9
	YOTmlJe2udS3vcEeWV02j8dT7XYilnqv2+jmVcWtD0j/sWJy9NTZ7GecX+mZIjfL9ukRR4tGe7d
	gXmw==
X-Gm-Gg: AZFdTZcCWcO4fR+E/AZxsqkZ5y0+Sw+rSFccj4K3lkZ/MaAtKB/LEwiAWAF3YOMM9Le
	KhApOHAwOt2u0E5B5ynG2z6QsFPJfO4bA+ededPZ7rO0t+y+WOmY9Rz80NVJOkc8K+XBIRbfclR
	tmntWWAf89qwnoW7NUKs7VeW8QYt+CQMeDALLFpm2PctdzGGaQGobiOSlhKFNHUQnjwl5Yt373D
	mYm/42tgNtxQ8aWbcXXb3XK8SU/9FGk2OxkU5srBbn7LOeujN3IxiAS979JWBWMiWsz1j0hOLfo
	/EXkvfNqDu/HeEUnT0ki0MOWpIPXVk5MihSywxR9grtBQejsmbQjgYG6IkiQqn270QzWoXU+oju
	HeaBwBOOt8kAvtuq5mQrTxSjsC4xTVOU6/dK6rSw5Sm/xsIRsdgvCg3RJs8W7Arftxuu9wG7B3X
	xPrl9qbQSi7ioV+NY4rak=
X-Received: by 2002:ac8:5a05:0:b0:535:1368:4582 with SMTP id d75a77b69052e-5603dcc8b27mr55872601cf.46.1797435701982;
        Wed, 16 Dec 2026 07:41:41 -0800 (PST)
X-Received: by 2002:ac8:5a05:0:b0:535:1368:4582 with SMTP id d75a77b69052e-5603dcc8b27mr55871911cf.46.1797435701301;
        Wed, 16 Dec 2026 07:41:41 -0800 (PST)
Received: from QCOM-LDTZRie9bq.na.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e85sm1855694a12.6.2026.12.16.07.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:41:40 -0800 (PST)
Date: Wed, 16 Dec 2026 16:41:39 +0100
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
Message-ID: <ayJsQVs7_6dMOpgq@QCOM-LDTZRie9bq.na.qualcomm.com>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209094445-mutt-send-email-mst@kernel.org>
 <axmD1uI882pcIQFJ@QCOM-LDTZRie9bq.na.qualcomm.com>
 <SJ0PR12MB6806E743C3319FEB8D231E59DC542@SJ0PR12MB6806.namprd12.prod.outlook.com>
 <axrGIx3pEgAW7OMY@QCOM-LDTZRie9bq.na.qualcomm.com>
 <SJ0PR12MB68061A2AB63DC81EC2CF36E8DC512@SJ0PR12MB6806.namprd12.prod.outlook.com>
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
In-Reply-To: <SJ0PR12MB68061A2AB63DC81EC2CF36E8DC512@SJ0PR12MB6806.namprd12.prod.outlook.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX1Xuw3/yJl4Yh
 2nnhLqRF5s3dh8XSBmijVJnv4mPSd/PVfB8iobpJEF3SQE5xvZNH8HlA4pJcK99R1X29cLlkIyL
 gUq5T3EA6U2RwDizQqoj+JjopHrI7IOHSmHjwOzwWtpuHtJFOuo2+9aJWgk/I+KabjHGbhgIA+b
 gFSSWVxWulYEYeDoS4cZgh0mqptKbcvtPKsCHHTZixIry8OzSpwUYEenGn/sBdW7yBqI26XeeTB
 jIzg9X9GGd/h68woKYYxSHrVLPaKRzUxQK4B9ffPp0LVOTdNBeTJQ+eCBBnIfGvDJd19bDMInfc
 rdLFirPKD6TAEcEpuiMLCi84JwLrLwjSpxJumLBBLt/dGy9nIUwcpNyzlTqPoFfT/aUJJILQDuL
 um8dtwJYLHKOAFnLUrXel6ZHyml+klbsyc/+rBL05dkHkkNllu0UUdrbHuLVxnD+dDkfjqvdyEr
 OJ7I990g9Q06fu7tSQg==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22b136 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=JaQ2dljMwjiaJ8C2Ps4A:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX0768k5gJBDLS
 1QLuanfuNbVXxG7673ds3JBLttKIVk7rP9/5BxOXyHipHnjS4o2ELkGEdJp5+zt6MT53MffTW9H
 CPFHbMOGW4Iy1qk+5jQkNqmn6oSOfo0=
X-Proofpoint-ORIG-GUID: YCDOMSog8MTZYZ0_Fpv_hQWgVHTXucS5
X-Proofpoint-GUID: YCDOMSog8MTZYZ0_Fpv_hQWgVHTXucS5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160062

On Sun, Dec 13, 2026 at 06:37:22AM +0000, Parav Pandit wrote:
> 
> 
> > From: Peter Hilber <peter.hilber@oss.qualcomm.com>
> > Sent: 12 December 2026 02:40 AM
> > Individual vendor-specific devices such as DCP would stay out of the
> > Virtio spec and not need any review from the Virtio TC.
> > 
> Not sure what DCP is. In such case it does not need any inclusion of vendor id in the virtio spec.
> My guess is, it is OS specific export symbol problem, where OS drivers may want to use some existing code to cook an own device.
> 
> 
> If the community does not have any interest in defining type specific extensions, 
> I am not even sure why to use virtio at all for such device?
> Is it to use the virtio transport infra? What prevents its usage anyway?
> Is it to reuse existing sw drivers?

Yes, the intent is a reuse of generic Virtio functionality: virtqueues,
transport, feature negotiation etc.

Regarding reusing the Virtio infrastructure without matching on the
device ID: When looking at the Linux kernel Virtio stack, I think one
would need to

- duplicate or extend the Virtio device registration/matching path, such
  as register_virtio_device() and

- add a dedicated transport, or have the device advertise a wrong ID in
  the range 1..63 to work around existing MMIO and PCI transport
  restrictions.

So I think it is preferable to use the existing device ID matching over
refactoring the device registration code.
