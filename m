Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440047;
	b=WX1FskfdxKluq2OSrr5kMpeeRoyPwp3LYZTEEzwlyt/0t9qYieWcDUMH+HeeyAFFRrDA
	 GTq2g08GZsSZ+AdS2jsnuPiHpB4++LOe0wywMOiEXkLzr8uoS419JiS5Ls5qOtmZhzDBo
	 GxDPqSQMzhOsbDR4Kdpjdd21MyL+bkUMBqx0MUws0haAw7Vf18yDMzzfOaFd8M4yJGcx9
	 lJSY6pkmkbK4w6kn2OLO8WPfAgJdzDawdy22e9eO9sn1EGxlWRHNykhe1nt4CdbK3ekjf
	 sWNpyQC/IU46J+h2YHUEYaxfoHJQcX+ByMIrdpuvE0h8vRyBoGsP5OL2mv+65/Ka4Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440047;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sOjJ+fhLQHQjRJIkZFsvNe9Yr+eiPNPwmKfviQ8ZO7k=;
	b=F/wKHBxXoqaU9XoqU5dpHNvOQJtMeOFegTHPorhBEutwg0iLNQaKWgeX3mZgw/S5dZmt
	 NrVcW88uoDrFt13PnyE1odt9HMzqou3ipjvx7fB+GN3zt31S0B9/DQ8K3ZDQ7BmrZw2cj
	 muqmoIAxF20uxkf/tkX9da/b9f2lzoHnf2bog64Kx7Ie36Z7jX2iaaaqM/WZgbpcSn7Xi
	 hFPjksUdp5aEEAwQhA8pP3pXCarunpK6x4jEGT2N5+7mt41WtvdkdG1+5dWGOlwO4NEwJ
	 Wzb1Y7nNrHgDK6W3vzFB6s8ImUo9Qx/OnsFNZRYTyaFyhpHa7SAZTSDAiEjynxgSI6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V8Hnom6E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GA2apldy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9A2606A31D
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 16:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F9A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V8Hnom6E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GA2apldy
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpT8H3947916
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 16:54:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=sOjJ+fhLQHQjRJIkZFsvNe9Y
	r+eiPNPwmKfviQ8ZO7k=; b=V8Hnom6EuRwTzAPZFX2q8/AvggpK4XJt5dJZLt1P
	UvW+kKjVmHAHYSRz4udzufMyBE47o3gWFlwvDlQfDGuJtZrn/xWODYyL7l0+rwEI
	7DkPMQgGOQcyvod/NRADUu2V2J8/3eWRb23E8EB+eoy3FtduhrNjrgoUJFTHrn8u
	izFkLx7KqYvhHad1zpTY+bDfa45zPdwN7eL6khshg2ftjdVidJ9/FWMxGl8dX44N
	GXb+3SFB0FNKJaq4wUCrX+dbTYaJvFkkxolQ1NA13r+fO/hxVtB60SLFSchS0nDE
	BhARPekbAdilqDZi5Ldm2pXaDskxoXnpVVVR7UsEApSy4A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9aa5ds-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 16:54:06 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eaf4e4f92so8297871cf.3
        for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 08:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797440045; x=1798044845; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sOjJ+fhLQHQjRJIkZFsvNe9Yr+eiPNPwmKfviQ8ZO7k=;
        b=GA2apldy5UEyQD/cm0ZsbvBxtiQyt+WyPnfh6XkJanZ4iijv8nmbNX0U80OP6a/8F2
         vDBz72XWBJ9w5fnyunqtlO1dH/oGNz35UDjujZ1CokVfjajr8aVu4dXlnmc7iTtHPEDa
         en8iJ24TAgH6qf/yh6IwxOxDE89j9w3lfe7eSEIul0ky1ZHTl3iaLpJQeEqHjnqgiTF2
         zHxMfLsJdlsE+9Ar1eBM03PNUMdRpZ8jgMcVsZUkW2RZ9ydFCdseKgmpU2u5pYdO4fcU
         KPHBtQ7h8I85w901OJdS04DxtCVVZp9G65NRVKkpJP3PuOmf/k03C5LbsJsOK2gMVjx8
         QxsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440045; x=1798044845;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sOjJ+fhLQHQjRJIkZFsvNe9Yr+eiPNPwmKfviQ8ZO7k=;
        b=CxVQkrVoR226gFltIxzgNPt+Wx1B9lENkRqcpKIUMunk2ayIFUz6FwL8B8hl1q7EFp
         0a9NEuqP6JxWAe/G5i+XgvEGuqkYwngl04f7duqxiLJk5lhNXYq8IrMRl5NDjxxRHmuA
         Uoa/ThD9L39VhWnRuxUEHT1hg84MrBJ7T2f9TnsTpiyaOrM1jCFApxErGlizNSJMssf9
         qnl0Jo1fSDLe+hpHwqbKjJ0XQ7xAnEJhiTv2lqyF0jljNmVxd9wkvhGpPixPrPu8NMue
         +Ds6HIQUcCRUfO97pPDjK/qt1YSQXKv4u/+SfLP3IQ6wr35XTUpRJog9UR9XTI0chaF2
         nOjw==
X-Forwarded-Encrypted: i=1; AL+hErFgJ9iEkOrrkOPOMVQT576GB+9KV3yVPZep3SIWcJwaYWrDapoaTWRWIGApmbqSBDL/OwNU6ECeZsckkYpnUQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHvqLO3fqypuLLi+U+Rsk2m/VjEN4+EzPajK3tpZZQYPn91kDn/
	eFDjSp0IKLm8AQxbLT5tdXgOaAJk/vY+Qq88iWcAAmUbrhvtlLjbVwCCZUUvfo+rf1CsLNdG1ph
	ot1o3xPPYhvyQ9orqwW7w+Pl1zBgIPms2YR7yJfUdhbcz6LgI1t6phKIUKuX06mNwBXZ2HA==
X-Gm-Gg: AZFdTZekBk8wwRNELiYdgX+az9wbDZxKh0TAO6VNX0r8AHjIQICjSLNaFAGsHMQdcXR
	GJjsvdWMfDjxDjLqE5Q0IV61Q05PPP0ydGRxvuRlqSxqw7ubpt1yakfHO2hegwC8WNfDr/KmZF0
	TqOyVoQTGq62iSND2yFfoJadzPWupm2jNaWbtbgpcZoUJ0K8rj1jDKI+1rXDzC9M7e8XQDf1w7q
	eGbMZeeRdxMcH5MjTGjPO6lBEbtYAEZq5f5veuejduWkfOPJbl2iFNhLmdzq7SEVOXMPZRphM3l
	c5okhuYn91N5hVxItX1Y3OdnqfK+QTEhxNFOB/NbufviLUT+KynAmI4XUoXQfhHWuTWHhJeI2+K
	8mtm2cwfGo01HZymf60QGaXpyWNa/UrJ6OUEYpOkMfBU6B25+H7XZfXbGn7IEFbVIMqKUB4aU+6
	Hu3o2PHuqyexQg0DpiZm8=
X-Received: by 2002:a05:622a:901c:b0:55e:b02a:12bf with SMTP id d75a77b69052e-5603dca91eemr46661021cf.38.1797440045036;
        Wed, 16 Dec 2026 08:54:05 -0800 (PST)
X-Received: by 2002:a05:622a:901c:b0:55e:b02a:12bf with SMTP id d75a77b69052e-5603dca91eemr46660671cf.38.1797440044510;
        Wed, 16 Dec 2026 08:54:04 -0800 (PST)
Received: from QCOM-LDTZRie9bq.na.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5edbsm96578066b.77.2026.12.16.08.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:54:03 -0800 (PST)
Date: Wed, 16 Dec 2026 17:54:02 +0100
From: Peter Hilber <peter.hilber@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, virtio-comment@lists.linux.dev,
        Cornelia Huck <cohuck@redhat.com>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
        Parav Pandit <parav@nvidia.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Matti Moell <matti.moell@oss.qualcomm.com>,
        Jan Kiszka <jan.kiszka@siemens.com>,
        Trilok Soni <trilok.soni@oss.qualcomm.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] Add vendor-specific device
Message-ID: <ayK-fcqdGCiu-Xgp@QCOM-LDTZRie9bq.na.qualcomm.com>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209211224.GB82825@shajnocz.csb>
 <axp6HoPmvBaWgfHc@QCOM-LDTZRie9bq.na.qualcomm.com>
 <20261211213841.GA813336@shajnocz.csb>
 <ayJjOYF0QyWtAF4q@QCOM-LDTZRie9bq.na.qualcomm.com>
 <20261216111340-mutt-send-email-mst@kernel.org>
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
In-Reply-To: <20261216111340-mutt-send-email-mst@kernel.org>
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22c22e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=DhuwxjjOogy-w_HZi7EA:9 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: V3Nhoq0u9DIQtnhVJ8mI1NCxBHTjswLv
X-Proofpoint-GUID: V3Nhoq0u9DIQtnhVJ8mI1NCxBHTjswLv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NyBTYWx0ZWRfX2B5/FJToI7JP
 +5U+KAjuBWaFYr00y/e2K1jhfN7a+nvL7SPWWj6ZziAFJjH78ytIHffyZXljkSgE35T8ZRWK6Fw
 St/tZshxL+v/EL0Yivj5hXdGXjfzYqo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NyBTYWx0ZWRfX+7KlKFnyyZpe
 RV52T29CiMqmIk4WyPLu12JpeYtvrv7opfGWsV/s4uELTxwROpQfCM6kqxv21uqtlmrEw65GhYn
 MzCSrqgM2yI8fpkhl+ykF7aJEad/3gQ8Yn2+KNN3GarIInyA3Pi/E1ja6ixmbbJy7IpnccktOax
 LhVKOshV07TMhrbw+UU8/MaDdB9CCV8JQUoX6dgr3OrzXeA+VkMSL+B6pbbObP1Ugi3IlM/guT6
 +NIi7qZghClBn5IMvaLDPEM01JK2p4u2tGlQbMuHCA7e9Rm2v/atWjoav+NqxRf+sof77HYlkYW
 Yu8NJzA4K3842HwjQU+oYB67o91kGQWVDEjnTiDvcNqRkQf2zVXt+o5kRJ6hEMN1U47XcowQ4IY
 ouBObKfkFnOE858nn6yL9CB/gZoPv4FaduMuJnaGLEf2zI69lRjYAcJQ+K9YHZNy7AKA/5+v6HN
 WDL1+HVLRZL8VD8cY+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160067

On Wed, Dec 16, 2026 at 11:15:33AM -0500, Michael S. Tsirkin wrote:
> On Wed, Dec 16, 2026 at 04:40:36PM +0100, Peter Hilber wrote:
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
> We can ask them not to bind to the generic id, at least.
> And explain this is to help multiple experimental drivers
> to coexist.

OK, the driver SHOULD NOT bind to the device irrespective of the vendor
ID.
