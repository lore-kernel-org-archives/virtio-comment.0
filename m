Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023549;
	b=F8bGnCpZamLY6nEP70sI1xuRN03Ks6GcS1xxxQ/K1g0MK+QNOEa2w1n3rPXcXCbsBRqD
	 Qg+/QLgL0nSB+7/KWvAjINXda/Z3JTIxC6PTScxrfXdCl4rFfWBo18AVvhGOy2P5XLTXT
	 Jfwd924279K3nGou6EQe7g3JcnfLWogDCx2MrWHZiNou6k+ZCsxFsor42dfwnqx5+7LdW
	 D9Gha4XgFKir17H5FyDJEIC2GfMuH2kbBQEFJhoPlaLCmh67JEgvo2NVk8t/DCxt95ojD
	 9ifvRCgoO3im2yebwOLU8cKgT14EK31HxASJpfvTb0S70GytZMEdyYGkIa7zhZysDlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023549;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qQL2iKqYn6Emdf94rUt39pU5wCfWugiYeQ1eKrIMULI=;
	b=Jd7H0+Febsez2DE/TacAmXlAc4IxEiM9f89Kp+AnIJqZkqt1bxYSf1axaSjG8xHNXj83
	 leY+HRMxw5oLVkWW+UOqSS8GRhPqkY11DhL0rKdLh8C35JZqGdGFYNI/EKFEcLUdJXLbk
	 HJtN3fkQGKJFHmB1BZaCuTMyDUpQX6R4QJ2nkowozFerdiy7QSiqn/wRe19EM2h93NoGg
	 eYL90MhFPMo3+26Msfb7Rxda2rVQZZJPos9J3olMfpxw2HvgIMxHkDszpVza9FzHAsEtw
	 G8E1aTjer82qC4MxszpO3ydK4+rdX7NIe4MZnzyWrsSkItW0DUQvGS9wexo5rI2JLSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GENOfKLU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="F68fM/8L";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE77B606A330
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 21:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE77B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GENOfKLU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F68fM/8L
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBK7cPm1598118
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 21:12:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qQL2iKqYn6Emdf94rUt39pU5
	wCfWugiYeQ1eKrIMULI=; b=GENOfKLU0oZFFSZumWEegrFlYcvOv8QUCYLb/4nJ
	sMiJalvCtiKHacrRc9C77I49/fHztOXI3kC7ah2mKtTgvUpsBE+PpSXV7607S1lk
	xw4kT2DzWoB/0IucKR0Esa90u45VDr6LSj24dDwPtRdUZsh+pFH0EkCjJ2OXBaDJ
	IG99TAylJUvkfmJLifHKdp4FYsKjwOs28BF/2o4JX4hlck3W+rfGIJo3z6aUS7Dh
	6vA0ACxxHUJQnertk48LCwuuIJf/KFy6VVJSkujS+4plQ/lcKNfW8Kw0gNwqYOTS
	YqtnGNrbDLi2G3mqN/8SLJ7C1RkOln6xF2uSnrEb8N2CmQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt939s4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 21:12:27 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e66b88b31so19022951cf.0
        for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 13:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797023547; x=1797628347; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qQL2iKqYn6Emdf94rUt39pU5wCfWugiYeQ1eKrIMULI=;
        b=F68fM/8Le6PW1lSSSJJYzdGf26MObqSfhKnfYajwqdLF1q/LKlRuXUccp39L7ZSq6x
         CbRmEDXc+pnsLZ+dhPoklXuCmDgyNUn4dHCHQZX+OuN0cVXzUL48DAmoxx/j7vhO3nUw
         F3oVbv6aBlOUji47m4hK/bF1wXKDUxSzCfQ1QRlWd5SqvbwuX+8LFLZIyljftJGbyRi8
         UfTCyUxyYXWuzHD8P1Lx2KCOiUYgC5D80CXXPf/fw2HD+/2fulzOjd1TunRjHMtc8W54
         slIjvctqe4nn4Xs4FRXlVt7wMWJzykZKUFiuESgP+Caoh5Wzp2BWHeFzGsjqaTiOYtzE
         2ULg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023547; x=1797628347;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQL2iKqYn6Emdf94rUt39pU5wCfWugiYeQ1eKrIMULI=;
        b=QyWJD0UW2bs2DGarDsxA7XL2QPAUE7OTNsgD/+ewWgS4UQXq6jS/evGYmqwhSEUN/J
         uiHv8VnNlSj0Je+Yh7HoNZmYYYCU78gxCLqiBWMzpApkCB5UsjgfKiDsoro9Tnh2mU1y
         igdoU4LJ107wNkMv3542iQ0Ua3hOpcmSSROIg16EL1Ly30oNPh2dwZ0fEhRwuYFAKq5h
         UFDsbkjTWR8iK3v2sk89ZMCeFfJGQrP7ordSsUIxDrkPgHfxMvfYlEc+wPkmsE8Av/2z
         M4oELNk6i78oGw5M06600i6vXxfaDxauONZxWWoa2MSEpPNz1leHdIDyWM1JJxbVpY29
         a7ZA==
X-Gm-Message-State: APuU4Z+vdP4kdnCaYrqXPqxSAmu15Ty7LWfX/BLaleblbgGGphXHRNcD
	FM6TGfacSZ2a4fHZXUGVxberS5s0NYW3tQSVLdf9bxBfZ3mM3JLVwhgfzh5X+LnY07m8q160U2h
	Qu7RDD0iJONmFwYQN4YV+W5NRnWhG7D8QG+ytcnfI6DYRXOxOvUrvDaHE/Tx5jrg2VoFsiA==
X-Gm-Gg: AZFdTZdAt9nJvaEcYcxXu8ypKeUEYfZuPE0K14X+OhhyG1A6cObpEUquWDT6tMEirKl
	cpueaXKKnMLldSdHB0rnddaKKAcYTkoQ7UjHPc3GejFA5WLAMvIag1xdWKadgpIU6Z0TsfUxmyi
	lJm1NtkVTGZ2O1iMGK+1Rt2PLM986hBUYqrAL+yu8MgmZsh2NHDuUXDVs9dgcIL6PEYew9BlfYJ
	NyCklBkD8rCkkcyFm0yC8fCl5OPyMQiwZ9XPINrafF08RL5qfFDAfBRtmWkd7/DB9PFUpn/IYbe
	922tEe4/pCPKcvoFKrLzdBda+wFqORfobSlLE6DZCH1VFZHVhxO57TyYd3XfZFCO7W9tSznb34G
	mACn4ibMxbv/otA1CfEuNlcBx4aFdzN5VVzPIRZwRht4gKuVV8SW2EAQ0cWlm24OghUxrrcK2FE
	pcbBR1Qwtd
X-Received: by 2002:a05:622a:14d1:b0:536:b7a:2ce8 with SMTP id d75a77b69052e-55e991d6e95mr65971591cf.51.1797023547106;
        Fri, 11 Dec 2026 13:12:27 -0800 (PST)
X-Received: by 2002:a05:622a:14d1:b0:536:b7a:2ce8 with SMTP id d75a77b69052e-55e991d6e95mr65971031cf.51.1797023546514;
        Fri, 11 Dec 2026 13:12:26 -0800 (PST)
Received: from QCOM-LDTZRie9bq.na.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc65d3sm123219266b.73.2026.12.11.13.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:12:25 -0800 (PST)
Date: Fri, 11 Dec 2026 22:12:24 +0100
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
Subject: Re: [PATCH 2/2] virtio-vendor: Add device specification
Message-ID: <axqv2KtvudbbC5q9@QCOM-LDTZRie9bq.na.qualcomm.com>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209104707.5845-3-peter.hilber@oss.qualcomm.com>
 <20261209162430-mutt-send-email-mst@kernel.org>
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
In-Reply-To: <20261209162430-mutt-send-email-mst@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4NCBTYWx0ZWRfX7T2sHEsrNFhv
 cViccegA5dsG7wb+aV6lx6/Lq5M2OWppBT7Y86XOXWEF8vXjEb3A6NziDK4YwyYRfr3hSK8g41y
 NYOri45BdO80EymTnumb1tcqv1nJH7k=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c673b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=QQoYMykWjZcbNrc7l1EA:9 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: GDvcU9ofvYU1Pkv08UfoPkTkbS2ElZ9I
X-Proofpoint-ORIG-GUID: GDvcU9ofvYU1Pkv08UfoPkTkbS2ElZ9I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4NCBTYWx0ZWRfX+dgEJk/DjYNo
 cEvsFvmTfcCKd6qSxAwrBWbXtAo4YNKECVU9fl+LGJNcGTgBfwtAIuF8xKWp7AMhbSR6ABUpSUI
 D0oixyPnG8W3Bc9L/A4Lcs5tQi+McS9CoE7uAs5Xb0qT4jt6k2W1qQMrPdb9TFo03iheOulpVaH
 0eDbD+JfSwajnk0G09gwQ8Dbn295wy98nctXY6Ic6CtnS0gt81YNlhSTtD2VvS8Ja4BWBhTyd7B
 v9BWq8kSMJcRFNKL2CzI8NZl+eA4Ns9LBcd2RBDH+BYcAW6X9d8WaYhjI5OUBe1p5KZTlGXk7T5
 LNRvaPtga7H9JjymQQ/9alM2x5pino83jrxDCB6IxEqCC+SXtI/5YszlZzwl9kKTkB3mGAnW5Ml
 RLpIWZFlwov4pZXRx+KhyXOOpkiNVJmTJ/Dc/HsPvYISzY1sJfgLkcPdpryLseNM86e5l++3zqo
 VDgeEBUwXXiPHmkoXlQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110084

On Wed, Dec 09, 2026 at 04:30:33PM -0500, Michael S. Tsirkin wrote:
> On Wed, Dec 09, 2026 at 11:47:07AM +0100, Peter Hilber wrote:
> > diff --git a/device-types/vendor/description.tex b/device-types/vendor/description.tex
> > new file mode 100644
> > index 000000000000..9a37391ce58f
> > --- /dev/null
> > +++ b/device-types/vendor/description.tex
> > @@ -0,0 +1,21 @@
> > +\section{Vendor-Specific Device}\label{sec:Device Types / Vendor-Specific Device}
> > +
> > +The vendor-specific device ID is shared by devices whose device-specific
> > +interface is not defined by this specification.
> 
> I am concerned about several conflicting uses of "vendor" we already
> have in the spec:
> 
> - vendor specific pci capability - where "vendor" is virtio
> - subsystem vendor id in transports - identifies the vendor but device is standard
> - vendor id in a bunch of passthrough devices such as input
> 
> so adding another one is not that great.
> 
> Hmm. So maybe "unspecified/experimental" is a better name? Or even
> just "experimental"?
> 
> 

Our first use case is not experimental, so I would prefer
"unspecified/experimental" over "experimental".

The recommendation in the "Creating New Device Types" appendix could
then point to this device ID. So far it says

	Meanwhile for experimental drivers, use 65535 and work backwards.

which doesn't seem practical for the PCI transport.
