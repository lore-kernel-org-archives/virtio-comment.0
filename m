Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435491;
	b=b/nqvozY36qVyj1UIzDeUIy6RYgQQVDp9zyYgGffu3ruMEt8iMC8aErlwKp/gCgVVFlN
	 qA151xHppwWcEh1MMISntdbskNz/3EWz1wKoI6R/ONGmPBZKuIGAF/VCtBiiacOIV/6jF
	 LcBE1JYM8TATkvgbeuZX31H7VO5iuaYBkgCwPZI5fjwjE1qQ1kYZyQvs6wnFTfNAcpaMQ
	 bsoE9HaTB4OSuitF6yHBn9rcDrNHShK7PdSMtzu3wB1nugAUe0IeE1u8QYoE07R5zLS/b
	 CbfrisBO7VOO19nTFt9ghRyiBCPJ8uC9nC2QuctRv9lxbAYT/z5lGMF8OQ+srGvIMOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435491;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+uWSPoXMgnQLO0LAFBpgJpRCa3/v3Z6IeOYFf3ScQc4=;
	b=5oLGuxjQkDO69LfmAo7EUkmj3AfSqvDLIAS4YIlj+Mj6uskC7RNqYwlE7dsDAMdbL2tv
	 4rqLH/tk68lQffDZ2BvfJleOzmesgz9Q5rE3oCGJAL9n2EkCtw4yhpAVt8iCL2xPvlpP8
	 P4QQcdbL1zdGEuUs7eU/ACetIPheJlyrguDRfeSHpTpcbwI+0xZBdzU26+FXwulCXDK0W
	 yPg3BQtuHhiFAbbyK7ifXyFerwhYgL0MQ5Ddp7M7Em7Ebae+0w4D71bwn9w4nSkiiM9VL
	 +4uNxwffGiqviMDA94UAdlg4O4czDr8hqFkUc+kavdk4YW2EzPPrCZwixj7i6YA365g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=alJS2V9h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i8twqruW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE2A606A321
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 15:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AE2A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=alJS2V9h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i8twqruW
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbDK9088711
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 15:38:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+uWSPoXMgnQLO0LAFBpgJpRCa3/v3Z6IeOYFf3ScQc4=; b=alJS2V9hTOMjcv9P
	om72QG9GNsBPedVSpECWxokfYGUByj5kMKo3+Czw984rc2UfZMgYxG5GacuQtOP9
	XyWxMyuZkWX3FlyAwzyzcvdoJ+hGzbKQo28XgxhGKefwghDZHcneYfkVSJ4qsHsR
	dv6Ktcj4g04x17QvMF+bG3JRplurF+CMtbrdfmRolt44svKeKU0L1Og8cSQe09AH
	fXkAruCBOLuoYcvaC8gRIoEs7XJ0IDqdu7egM3oMH2L68WAy1bQ1ZQ0KNmCOEy72
	yItewuc7wbLh/NahxtqyxULbKK36ueayV2TRKrF0IkmsCtUeiKGqGLYOKOhy3E3+
	Ri56vg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs3c31-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 15:38:09 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602169ed7bso40378521cf.0
        for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 07:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435489; x=1798040289; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+uWSPoXMgnQLO0LAFBpgJpRCa3/v3Z6IeOYFf3ScQc4=;
        b=i8twqruWm+kt74lmMg6fr37uBmP9wNG68gZbtLCJcR5VLjE2Xy0AtSba7ywQW57P++
         FevD2v4lfrxFFU9T4y0HegLbTQLptKC26uz9DqmJ99IwZfnk13A5WRPPaUgZw4F7PacA
         A6brzb5SnaHoYr8hRqFdk+1+lBeRUUsHuqDLSne30dHTWyxwftsjgRzOMnRsp0ZcO/2h
         Yrcb1EkMkI2gofbQAxEeLe74txciIqkkqVAhvs5OjVjblwlFMTVuWcxId9yy+JfQSvvR
         hfkYAOf049YklP08EA83lM4SrXONFVviM/ljvqXtFLEU+RhrzF7A3WIqPNmXKR/xcrDU
         mzqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435489; x=1798040289;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+uWSPoXMgnQLO0LAFBpgJpRCa3/v3Z6IeOYFf3ScQc4=;
        b=hbrMDtgpDUBNQxiduzEqilIdj9z2EFil6yyLWmOWvlFu0iPF18m3Iv4yGje6sZpcyg
         iL5VgxIhn/1iHh7zmsJxvkL9M9xi3iigT2GbbuKOAoes/SrchnDorIEiy5qyIxe4t9w4
         5fwD7owwvej4wCsgEP0i+o9uIiTWXhoU60OYqmSEDUCS/uSXMfwLl8YozjMekpnuWg9q
         87lZgdKx6yWG4hpEgRKDlZg7bEdit2KVB3hiUXapvKr0yurAoM0/4VYToJJZB7nmiDlJ
         /TITpYUqMkTe1Jd8rxSD6Wdby2JML2vVzEfHBzw2/mae3oG5x4C4gjEACEZwrJu8RXP4
         F2YQ==
X-Gm-Message-State: AB4q+uEtxfTlradDtMUYRPxGwJUWKY+nQssBoeV0w4FRGlD1eurORhOe
	QH4ulfNGKaGn2o7xMKZDf9/fWeNoGKKYSpPN3rQh5dCjmY7t4GKg0U1rPxtXL9Uu3mlpu+7RcV1
	RQ8IeKE/50fZjH3to5+43Y/RgtbqTkM0cqqgukyn8T+4H/lnW81t9Oyd1GXwdfqtfhItvtw==
X-Gm-Gg: AZFdTZdm/BPt19Te2IWbjIv/QpIIlolqKroQP7eNS5PKmUMxDek3/mi/A9jdsWBHWP7
	OZ0XKaMV/NmoVC/8FKbZNWin7FJRBi0UKHeqC37VJ60WwH+FwYs7/0qz03ufqDNYHcrTuE0PZS1
	SHyBIaWcxsehzoHv1mfsCY3pf2tetICsSldpzHGgE5lq/DXpAAy3wAZzYNlnmQfmM5774W3hza6
	7LIbX/thp+Rv/95/DeQOOkqIDJIay5ribjqF7KahWRpVBBDGaWT69fJkuwUtZWXOzzCtARTdsQg
	ZzYHWHta/9+Gd60SEdLydX60OMdiottE7fd4ye5KkyQ9naK2RiMvjazX86hIxuXdc4a/b+ZmWYn
	cHJbGiynpCv/uCEqzJgFyNdkN8Gjt979XvRpyr2RtcEa6TB2tYkGGJFRdFEN1FX5RfJTaas6Rjk
	R5sR2XFKwQOLtz/V9soD8=
X-Received: by 2002:a05:622a:588c:b0:55c:6662:8f2e with SMTP id d75a77b69052e-5603ddaa61cmr57654771cf.30.1797435488493;
        Wed, 16 Dec 2026 07:38:08 -0800 (PST)
X-Received: by 2002:a05:622a:588c:b0:55c:6662:8f2e with SMTP id d75a77b69052e-5603ddaa61cmr57654261cf.30.1797435487943;
        Wed, 16 Dec 2026 07:38:07 -0800 (PST)
Received: from QCOM-LDTZRie9bq.na.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0c13sm90743166b.63.2026.12.16.07.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:38:07 -0800 (PST)
Date: Wed, 16 Dec 2026 16:38:05 +0100
From: Peter Hilber <peter.hilber@oss.qualcomm.com>
To: Albert Esteve <aesteve@redhat.com>
Cc: virtio-comment@lists.linux.dev, "Michael S . Tsirkin" <mst@redhat.com>,
        Cornelia Huck <cohuck@redhat.com>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
        Parav Pandit <parav@nvidia.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Matti Moell <matti.moell@oss.qualcomm.com>,
        Jan Kiszka <jan.kiszka@siemens.com>,
        Stefan Hajnoczi <stefanha@redhat.com>,
        Trilok Soni <trilok.soni@oss.qualcomm.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: Re: [PATCH 1/2] content: Reserve ID 52 for vendor-specific devices
Message-ID: <ayJrg_G_TRsI-N7P@QCOM-LDTZRie9bq.na.qualcomm.com>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209104707.5845-2-peter.hilber@oss.qualcomm.com>
 <CADSE00JCii2X4bwamtcN=0zPJKrMMeDJtQd281RxGU2MoXTQ2A@mail.gmail.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CADSE00JCii2X4bwamtcN=0zPJKrMMeDJtQd281RxGU2MoXTQ2A@mail.gmail.com>
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22b061 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8
 a=ns5HOWYz-Ox6ttHS1kkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: uDs1i4X6JVWrwYo2TDkUlNsuPrNyrsRD
X-Proofpoint-GUID: uDs1i4X6JVWrwYo2TDkUlNsuPrNyrsRD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX++n9KlJCGQa+
 BJGRaQfyJGmHiZjPA2qTSVQ0P99Y5fuRxzNnD2o9XiWjU+augMrHNGUXZy9pShJhU2Vvq2jcns7
 my6eNan5A0R/QGu0XdrFEhC0ks/5DpU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfXy7JsDVO11AJV
 r9Fs37T4eHB437l2ZP/ffAMs0JrvyEYb7NSZYSxltqG5DNzegYN9ShtToatnFL0Gv+RwNxPS0t3
 bzeTrSczpeIeS62mzSALYfauGZPOwSV6/DjTOVCEUBfWaIF7q41jDE4btZiaGdpElqCcWKodnZ5
 AV/j1oeP/Vg1XWw5Y3hoUGy2K1sN/TOvv8Ng2KQPAXKlel/sJrGz0iy0MdNUCRx9fjlzA0mZgTg
 1r6TCXMF7Ey7C4hRDLQl5TAyD6Fw5MVVl1uWC8JreVBxXEDs8V2ICFFq8XQDPVSYPL5xyTXbswI
 6QfAVSQ9h8oiM7vp3mMVQrQFmYz1rSFpa3QzDGttL00AymG3kDOQDDh4uPBAEXfyTPfScBeicjv
 rDkm3zyRH4qi5F+rM6Q62v5hAF5swcRCZhq7RTBjldbt/I/Vfc7g1qfZ/InNR5wf62PxNm1ljWS
 XTmX7xTRHEhcuKdA/1A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160062

On Tue, Dec 15, 2026 at 05:06:51PM +0100, Albert Esteve wrote:
> On Wed, Dec 9, 2026 at 11:57 AM Peter Hilber
> <peter.hilber@oss.qualcomm.com> wrote:
> >
> > Reserve a single device ID for devices which are not defined by the
> > Virtio specification, so that such devices do not use unassigned device
> > IDs and do not need a device ID reserved for each of them.
> >
> > The Linux DCP display driver series is planned as the first user of
> > this device ID:
> >
> > https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com/
> >
> > Suggested-by: Demi Marie Obenour <demiobenour@gmail.com>
> > Signed-off-by: Peter Hilber <peter.hilber@oss.qualcomm.com>
> 
> Reviewed-by: Albert Esteve <aesteve@redhat.com>
> 
> Thanks!
> 

Thanks for the review! Unfortunately, I think I will change the device
name to "unspecified/experimental" in v2 as discussed in [1].

[1] https://lore.kernel.org/virtio-comment/axqv2KtvudbbC5q9@QCOM-LDTZRie9bq.na.qualcomm.com/
