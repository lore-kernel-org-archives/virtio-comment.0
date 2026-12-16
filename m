Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435641;
	b=24HoURhTgBm1cAtOtKogFwLxltSJzMDALXizyc3xb4Yh1N5RsLb5Q2X/wpQSY5AtpC6V
	 XN6GyTqSLlvjMfdeaxsm6PheOcVzs///yo4z+8OK6nxg9IvgDn5WxlBpbb76XeDvh5e05
	 iEd7yhkSnSdwh4KASfPGw21Alh6Ox33wepXENcLg2/ipZOYXBCdIlNRcL1i5FpclWwB1o
	 FcTfGpE6nvzEWqpxLueejTY4A/fjxXD0r+S6v0R8ec6y+6miDkFSdUdD+wg6gX+/JQIcj
	 VDdBe9cMcreZOMZFuXJ0CJGk5h6diCykuI9XTq7uT1A7kxjaTewzi+mVge1+IaT2V6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435641;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r+BEDpR/pnUQO2jyhQsEoBiak5+VLxMzBlZz576ngVI=;
	b=Gixde6hXmDL1En2aWplHF+4nCsHGHRr7KDNBcOfnlft45aelgZiEFPzs48P7xsmjUUSO
	 w2Zw60kOpsPM4JxK430Gt6jJZzQFO0B4+m58hVBrPLHfiU/9hTnYf1/Uaz5VI7wfYXWq9
	 ilifT6syqdbDTBdrQvplPK3J7KQDU95fl46AgJQE4WbgW1RAhU0m5xZy4HI95qU++XMef
	 Ga+PF+PFoih+2Cx5UFjzyyaK1UbghI8x5lJVw5TZ41T4uF9lXMOaZeg36yuZ+viRY6z7g
	 0U/UuKFS8BBRU43uSugsYcg77XDGZB4QZxXX81Wi3fYf2c0gj4Y11+d9o50iFNFjcvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GNtj4uiK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MidreFKv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A06D606A31D
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 15:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A06D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GNtj4uiK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MidreFKv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbHtn089115
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 15:40:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=r+BEDpR/pnUQO2jyhQsEoBia
	k5+VLxMzBlZz576ngVI=; b=GNtj4uiKrEuJ2qSkimKBdx3MwVuVl6XU5AVNmeND
	jp9V4VL4HRr5EL/jUlKPhFfoUP1bdGhSqGh/rQCji3ouPOUtG5h1MlOPNCFWjGxj
	WeM7WEhazPgg2hClFsl0bFF7Qb609haK3Ydsiybn0Bq00R0IXi99k5AcHp5eNhy6
	2WRftCpZP8z18zKUB+KiVEcK404/D9vBe4rT5XEyCcOAQmUmUkUKOooFPjtjShzx
	BlzNzLQ5FeqQukjVy3v0LNPBpHiZS+3bX8P4TCLAauiQA9wQia8BjzxfVR/4+G/L
	8xICAxo+0Zh3Zy+d8KAYqZsnVrzIs5HKKtWZ4/JtMzEFOg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs3cd9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 15:40:40 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dd762487so55614856d6.0
        for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 07:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435639; x=1798040439; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r+BEDpR/pnUQO2jyhQsEoBiak5+VLxMzBlZz576ngVI=;
        b=MidreFKvi5SG6yY8izYJJbk8ad5/B1DD32Z/EwUXAHr6kv89y1y3FZgUnt256m8ibB
         oeHvW8wdLf/k4Wj93Yj6OWgQOpst9b1NfZ6dJQQ7QkqgAn/YX53YpxEmdeZCyViqpKJs
         MNTPEk5Jz//bVnEeTLp51i+7StW30MkWn8jQA8fiz5Af/VRx4xEsdWDujCv00nTo+yOw
         BKXXigt7W2qUJ+R7DKXQiw2OybyscAzzTeJCkWSAueBn4ZbxLeG/psoRQKwDVrQw2c3d
         2xlGsPbXfL8yF24AIjKcXqzTXLHzZ3ChYDvkYpoAFuBkaaMqyAQwQB61DCg2/tsyVhf+
         2SFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435639; x=1798040439;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+BEDpR/pnUQO2jyhQsEoBiak5+VLxMzBlZz576ngVI=;
        b=JH1jUmak9bTn1JnfOJnpeoFA00N7LPAsOKTPh6Fh2Ou9LdJ34HU2rdq4wbkOtfXhu2
         euTJnoeZdFXPOIV8E3fhRCYMjnELejXeEtblrsYVTAqIpjrC07BTm/5z/XbKSoD01Lvl
         O2QFGmmxRVtmWNsPJ5Tjs/unQTimFBXzuc38GR1BvuOOG/gHziTzf1hlRlV9vzCduBVG
         k9S7Ufveu6ohwW3oNl71xrm9yFLr+zr2yETTiBrc5GdcStw8c85y8zk5a7J10/j2ljOV
         IKlEIHsMD09CQZWBdZpyx+VGfSkELEMW0DcMETCM84ZxpG+jgEucTDqFTURyXk/IkAqb
         XLgA==
X-Gm-Message-State: AB4q+uF90wdq3GZfK80JXjIAJBbQF+ux7iGpw8Y0Na2cZce0I4waGae3
	FLzy32LF+C6GsIK7lJ/m8WwJcux3jWgte5tWWlkVsspbug5Ls34lkJpzE+WGkDUZY8NoTQCPxzw
	iRHcguK654zyppI//W5GrUdgkWWaRc4QHl666Nvvyd3h9q69eY0Zepktz/LaBkEYbQTeKOA==
X-Gm-Gg: AZFdTZcBU2dTnLv+5iZ3HphTYwi1dXDqAk9pL05cLmzMXVZKmXiajhZSgaP4nePSgZo
	H6ZoFowBVZlN368BAkAtD+9YDJ8+r8fi/ZjKXjq/NJkovTAbMlnHZ2QpHd4Mwz3NF86VVbQwkeD
	bGHcsTW2LYhhCbrzSV1LkMQGRLV5PoSrXslSAsA3TTrmoIsz2Eo70BTzl4x3bWcWKHyHT2u9Yy5
	T3F6/BbjvziW17OBYGMTYx7Ii+4Qlexk3xZ1SJPi3SOx44HAuPhrD2QjJBZbcCOdGM4jRdelOuG
	gc3154gNWjJMvKPn08RULl+irRdTWRIfTvpKmFr83ZV8ZU9M+fgAgmLfZT1tl1yUtmle2BZqoeY
	R8tFUinJhbcpdYpwh9X6OJ9GzM1SVdcGWfTmgofydizW/aSey3ZM98sctujFBWExaSwSHFr2ufh
	OHq9srboCrwUp0tWRdmVQ=
X-Received: by 2002:ac8:59d2:0:b0:560:35ec:2049 with SMTP id d75a77b69052e-5603dde6f25mr56013761cf.45.1797435639332;
        Wed, 16 Dec 2026 07:40:39 -0800 (PST)
X-Received: by 2002:ac8:59d2:0:b0:560:35ec:2049 with SMTP id d75a77b69052e-5603dde6f25mr56013071cf.45.1797435638765;
        Wed, 16 Dec 2026 07:40:38 -0800 (PST)
Received: from QCOM-LDTZRie9bq.na.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670efeab4sm88353766b.81.2026.12.16.07.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:40:38 -0800 (PST)
Date: Wed, 16 Dec 2026 16:40:36 +0100
From: Peter Hilber <peter.hilber@oss.qualcomm.com>
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: virtio-comment@lists.linux.dev, "Michael S . Tsirkin" <mst@redhat.com>,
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
Message-ID: <ayJjOYF0QyWtAF4q@QCOM-LDTZRie9bq.na.qualcomm.com>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209211224.GB82825@shajnocz.csb>
 <axp6HoPmvBaWgfHc@QCOM-LDTZRie9bq.na.qualcomm.com>
 <20261211213841.GA813336@shajnocz.csb>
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
In-Reply-To: <20261211213841.GA813336@shajnocz.csb>
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22b0f8 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=m4QOf7ygx2NZLHBc-zAA:9 a=CjuIK1q_8ugA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: 988NkqP07XtbyOl_4XdE6P08BlQCj6hO
X-Proofpoint-GUID: 988NkqP07XtbyOl_4XdE6P08BlQCj6hO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfXz/mefRE8uzkI
 /bUitIOQAXIBzsMu3u9FaM8YZE36Vn2p/OAo9jzRaUm7kSpRs80EDwV2uxZhev50PYZI9NBrk3a
 PgW6ZXYRCCSDIqIoPwp7VRPBVFhhFTI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfXyxN08/xi9rI8
 PJI8K39x98D2JgtOkGR5egeMKKIlrTjlHIWYOMFn3hlDuHoKLVYelhq2yASvKd0RXhpvwMfVFJ+
 D/OdRHxO8YbubPtVKL1HEUnbS14QVdl7prMPEijWXhXbAMt8NK4JjiCa355g/tmFm6YsZpXpAjx
 29VjnQ2nav/fSSBbBwYVM6ZTtAiRWh8PbWD0sxUDzF026ms2nw6ojXbpCEijFTKb5JyU4qTpzOQ
 IbiyN2tRjTPHNhhkfI81KwUFV6MTgt8SkVYrqEsZSqYaQGkMnP0cx9bC48Qag2Vxew8SDpnz1rN
 r+PP+JDQRy4xJJMuN/J36DabyftUqMERMNmC2CLJ64ooQD3zoOL6theAC3UUbTdRNZdLzHRFquc
 X7X8JYicFBThnSEFIOBObJiiYk5iHEmglwy4s6Gg0U8gJynpg/m8bwzIs353nnV67aMRKYTJiIU
 vmzOW2xCEPRn+NdrLaw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160062

On Fri, Dec 11, 2026 at 04:38:41PM -0500, Stefan Hajnoczi wrote:
> On Fri, Dec 11, 2026 at 10:06:32PM +0100, Peter Hilber wrote:
> > On Wed, Dec 09, 2026 at 04:12:24PM -0500, Stefan Hajnoczi wrote:
> > > On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > > I'm not against the approach in this patch, but it's a middle ground
> > > between the an in-band identification mechanism and a completely
> > > out-of-band approach, so it would be helpful if you could explain why
> > > the approach in this patch should be chosen.
> > > 
> > 
> > The original intent was to keep open the possibility of using a UUID in
> > the configuration space for identification. But as written above, I
> > think it might be more acceptable to use only existing in-band
> > information, the Subsystem Vendor ID.
> 
> I'm glad you're investigating in-band options. That is where I hope this
> will land. IMO the advantage of in-band identification is that it
> eliminates the risk of problems when multiple vendor-specific devices
> have their own probing mechanisms, which may not play well with each
> other. It would be nice to have a standardized way of doing that.
> 
> Stefan
> 

I can add requirements on exposing and matching the Subsystem Vendor ID
for the MMIO and PCI transports (where the ID exists), assuming that is
not considered too prescriptive on the "platform specific" behavior.
