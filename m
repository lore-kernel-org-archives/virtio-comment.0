Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435882;
	b=VFvtmimkGxFn2iwPVPotpeLCi31ymm8gJ7R3z96WT2lUYsWBKh7UNMc3ys82qGnPeVjL
	 pSOB9TentczAvZG6nj1qERj9OIJ4F4B9uxh70JtFd0pxGtdhhcMeSJvHY/mAw2U/pScIF
	 /0Kh0LAECFTqPtXN7JZXnAof3z3AXSSMBOdBkW9CupYdj3FaCFKVjAxYqBhBD74fGzOVd
	 KcKXCNSoqufZ5c5EXRLQTm+L5phutnEkXZquRUp2zRCBX92Olya+8pF8Cn5Ilq+/MjpnH
	 W/UsyXe9nZYyKDbAHEfP/67qKpwR149tMEMvBpjw1hsffWvkuZHsd84gO8YpcTbRcVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435882;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QHfrXTTxAb1fJtmQbK28m4Ge5ghxn4fqjefKyRjZFIg=;
	b=k92VEEKrm2recuoA+b9kRhBaM90hPzay23da/4OtbArwxOnwaFV8RSud2fSVcsyFC6PN
	 zucBb+poFtO0/hqVAaXWBXKZuIlYokNFm5XNO7VJrrLs+U5OEBQHK1b9WStB1TUmHWzxg
	 GPkQCmRThsJnV5HkY/OdjUUiFO9jhZUqAwKMKfoqhY4DXPLddnXcA4mZ2lpLikNOIL4kx
	 q3xwK36s9O8CrgJLjg9RPe4pkgCq+yUhaNLexabXBjWgKT0Egtxyovb8i60K91KTCG7BX
	 XOe1kQFNKcRnW1vwgCyLQfcavAzISNvwB5tVsj0wVAmzR8VSJN+gkhdhZJvaeqUoABw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IkgZpuX0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xqcaf4DF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FAD606A320
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 15:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91FAD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IkgZpuX0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xqcaf4DF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHjOM1762017
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 15:44:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=QHfrXTTxAb1fJtmQbK28m4Ge
	5ghxn4fqjefKyRjZFIg=; b=IkgZpuX0XYRwGqDa8Fa41CxnpXRcNaxLipIQaesZ
	U2LA0seY2paF2Yfl1S7t+4M17QnoKhvq7TsvkF6mSDRUW6FQ4w5lQUTsL3Sn5iyT
	XN9pRb3e+uG5QLvKszgoPMlg3PLwTK1Gf80xvAYqevaaYEQgLSeeu8ryFdU5jWY1
	Q9egTbxjkCQrDkK7Lw+js7qoKwtO8OnwFKWKlFxt5bFtwaMtVuG072biFeuGmYEH
	it7wQmCaXpyr/s/+U19poC5OFb6Xz5f3jrjXSMmDIzrbiPlOiK7UrEPb8eF9P4W9
	G6RRCR7xmQmJJcaEfxdhistlYyRiU4lMo9F8+Y8Eefvs/g==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h0aua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 15:44:40 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce0e35f71c4so1454930a12.0
        for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 07:44:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435880; cv=none;
        d=google.com; s=arc-20260327;
        b=j8iYtkw1Mu6iBkwBXdLtR0NGDTbMBtrO4QOkuTwc4LcDNmRdZgFfoljgIDlOJiuslt
         gZS3g1pwfzsZgOcM51AL8E8GFbYmbhlrrZQwXOLN9yb/CrtDTtRYKN4B3MNbhoII1sGy
         dTwBdD0cCtBi3xqeb5BTWPWQWf+ErwCqLTfxzVv/pJJiECdPCdJi1OP9WCbI6Ucvv/W3
         kH0xXUjdRtKYkgWUxyvpeyujvfT6xefU96BmkwgtmjL4x3PU2CX0mD2uhZPdm/xbQ5lM
         2fiK7ZuXRxnFSwa0D62awt5nMq7VVsSRCp897Wt+Z5D3jgdJi0GaoHtgGXRbPhFxTBC+
         SGfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QHfrXTTxAb1fJtmQbK28m4Ge5ghxn4fqjefKyRjZFIg=;
        fh=GLV/esT8nw8Pay7rAqZOASc1J9w0/dfAEpMPWAvOVfU=;
        b=WDs/3jcLSzMBgz1tLUSOpaETHZUrIONs+tTwewWf/3iKw0pelW1v0Oi4gMVuuTcTDJ
         YDxmqfbmeKhibHWLTpi0X+boD7/HG06yeoDtrEpEVODGK+REGofTAD4wqNeTlfwylz1z
         urlwXfXbwRWrQ0H+yOcQDf7Gk5IkGhaI/Gy5LSpW7jWSCIMcJlzq6BAmW/7776zrCeSG
         /BYk3SX7m6cQyDCKd/7DjIWwt/yDTYTpuOEpfBFuI1Uo6J23fUPB5Dg3mNAsHpgOcpAZ
         S0Rn4Z7+Ao9961eyERpGxRPGiwMgqSbW8smLxQe42ZPFnYO5HlA/IrRMbUtwWio4djXc
         kZ7w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435880; x=1798040680; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QHfrXTTxAb1fJtmQbK28m4Ge5ghxn4fqjefKyRjZFIg=;
        b=Xqcaf4DFObNcNrs7c2uyWjXEt9yn0Umlh3+cjyKVNFWWOYujRccHiOV+Cc10qIu3j9
         o/estyuj+/7DvRiUXNcwAqMjtaIfGK6dJWx4KzltzibPTzR1mCukeQCwZciYdT0/nGUo
         61+2yuSyGLbm0NCArcKMkuDsKKmhRLDmKo0ah3syqpm1zgOKKnSoGyHPWKv95mbiyNkn
         NlkrbwlycgfQrTNO8YJEya1clnZpF7zbT7iXXb6OhylF0r1HOBKjQlWt0oAyqhdkkzTk
         4VMAMxUPwL/v5+HhnaYFJTqHA7s2f3Nor38/ZFqBD1zPW5vXC0qIWRtGlWWvp1HEVB4r
         DuVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435880; x=1798040680;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QHfrXTTxAb1fJtmQbK28m4Ge5ghxn4fqjefKyRjZFIg=;
        b=IcVRPr6TZ0BEWDlG/HPk6UO7YKQRb2L84dyc4e1+mFp15ZPbjGOY96NkQAkVGZetVW
         cKuqRudW/65kb8PVj7l9aoPT250YrrUotboxQvQGaYCc2IE3i2AmGE2sqYkZH22UtvdH
         yVrCoKwrTwlo2c+UfF1GxVxRRbKTUIbSQm1ZPd6xPbMLZpeXd4Yoet1mw8Ol0/63bKYm
         U6IBwoOy5fNUy+21KiZxShJm3MtHP0x/7vyOcIqQPq28qYEnRXzFFepUlxOudylk1VLd
         6FrXH8LqozWl1I2RJOqIjfUSq2kXL3nGIeg0/QOJ7pTUGYRtxONwMkB3L6qnSjs1TcXZ
         V3OQ==
X-Forwarded-Encrypted: i=1; AL+hErH8o8UodZ+eTrLAZ0k6Y+JuVHj2b4d7rD5awsz26zUebwt5tYTapAqokdt+Kx7/xsJofcCINja7Uaa4xYkiSQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEHkfuAbCg6GAEgTx3tufSlGAUqHP4StrmZcwL/Q74mOQyFOown
	8KeAxUj7n9/mEFLu147p2lRbioxRJeK9ktDZTOD3XbIcbr2yzopZnwQX+jkK90Mprivl5HYAK1S
	StLypwP3WsrioylR0PcTDlQBpvrFVP/T3nA+sIDLSETBdlKRP5ncLV3jcsK8DNGqbdKp/tnzJqX
	+qvdVxaMcFBuByiq0mqlxygB/JhF8z1shYpXjTYZBC6GJU
X-Gm-Gg: AZFdTZc1vrYz62/5wawexqoB1PFUbVR1wKUY5lgQnjjmiHEFnygz3Iopnh1fxBxXL6u
	2swKluQOjuNLoYUsG7vlzEcq+al3fJ2TQ2zUB5oHAenmYp9hAxsYmcxuZYwZsqqAbHk7xaH14Xo
	3Ji9gF6McWrPySHv/PVimHjXEJcyl8JVeB2fQIfVR2uix0TbwVXa8l8GHIaytCgyLtHH5Z5bFte
	Y3w5dRoJQ==
X-Received: by 2002:a05:6a20:3d06:b0:41c:1a22:6b65 with SMTP id adf61e73a8af0-428313cba29mr2783315637.66.1797435879741;
        Wed, 16 Dec 2026 07:44:39 -0800 (PST)
X-Received: by 2002:a05:6a20:3d06:b0:41c:1a22:6b65 with SMTP id
 adf61e73a8af0-428313cba29mr2783291637.66.1797435879222; Wed, 16 Dec 2026
 07:44:39 -0800 (PST)
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209211224.GB82825@shajnocz.csb> <axp6HoPmvBaWgfHc@QCOM-LDTZRie9bq.na.qualcomm.com>
 <20261211213841.GA813336@shajnocz.csb> <ayJjOYF0QyWtAF4q@QCOM-LDTZRie9bq.na.qualcomm.com>
In-Reply-To: <ayJjOYF0QyWtAF4q@QCOM-LDTZRie9bq.na.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:44:27 +0200
X-Gm-Features: Aa3M54qUTXWN32pH-ytsEELkdmvgMRjE3as8Qhfi61EPYh4L2qKkaXvSvbZCrRo
Message-ID: <CAO9ioeXyvMjK76PUx1pUs99AXYANFD9nxKy4oVVM5js6a5ym4g@mail.gmail.com>
Subject: Re: [PATCH 0/2] Add vendor-specific device
To: Peter Hilber <peter.hilber@oss.qualcomm.com>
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
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX0iJFsNHNt5tQ
 bB2rTAvofjbM5o254Z1l3YJglTmQTHFSTs3UDIDrQYbZ/rUm8hfpHFagR938hJcMGHcmak18s26
 Oovy3cfCuuNIGncDH80MmpKUV3uIuh3AES1Ma4a6SZzAUNp112cRxwig6n2XQO98CHTkeqrojs/
 glvLSJmrKRISe55FtExmI3Jyby5sRSRcXigWYfStXMIYYMkpkIAdj8wdohizj6R8WoPPsxUYMdT
 hShwDaakWLthMVFTaiuKBGRwJti3D0M5Envcccv7ZiXhhyTjRZRAHpCUsCHWURXJaKO9QZ1rQuQ
 5yBJb3Ix1d/G7NURSA8Rbot2sbI0uvN5unbITg38/9c+UYQRzWrR9DC2TJydR3KHNSkjJa5rjUN
 rLdRBExIHkbPOkxovb14AmFIcaPunckSmTTMHNk1TYPyrRlnUGX+P22bTnVH6WVF695cQeLh3kF
 uCNpb4mR3+MKakIyYJA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfXxSYDr1RbXarY
 CZ7NUINEA+04xV3aY0QeFghR9J+bNlu3QRiNet8Ti4BIRAYovRspe0NUFUQaUyzLM1PAvDKlEvh
 4NJ2Dg9ZvSE72N00wqc89+P1fgbMBIc=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22b1e8 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8 a=bAFDN2ixktYWxPWlVkIA:9
 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: qf6VV3B5uUqCMB7H__5N7R5wfgQjncYj
X-Proofpoint-GUID: qf6VV3B5uUqCMB7H__5N7R5wfgQjncYj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160062

On Wed, 16 Dec 2026 at 17:40, Peter Hilber
<peter.hilber@oss.qualcomm.com> wrote:
>
> On Fri, Dec 11, 2026 at 04:38:41PM -0500, Stefan Hajnoczi wrote:
> > On Fri, Dec 11, 2026 at 10:06:32PM +0100, Peter Hilber wrote:
> > > On Wed, Dec 09, 2026 at 04:12:24PM -0500, Stefan Hajnoczi wrote:
> > > > On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > > > I'm not against the approach in this patch, but it's a middle ground
> > > > between the an in-band identification mechanism and a completely
> > > > out-of-band approach, so it would be helpful if you could explain why
> > > > the approach in this patch should be chosen.
> > > >
> > >
> > > The original intent was to keep open the possibility of using a UUID in
> > > the configuration space for identification. But as written above, I
> > > think it might be more acceptable to use only existing in-band
> > > information, the Subsystem Vendor ID.
> >
> > I'm glad you're investigating in-band options. That is where I hope this
> > will land. IMO the advantage of in-band identification is that it
> > eliminates the risk of problems when multiple vendor-specific devices
> > have their own probing mechanisms, which may not play well with each
> > other. It would be nice to have a standardized way of doing that.
> >
> > Stefan
> >
>
> I can add requirements on exposing and matching the Subsystem Vendor ID
> for the MMIO and PCI transports (where the ID exists), assuming that is
> not considered too prescriptive on the "platform specific" behavior.

This would mean that here can be only one "custom" device per each
PCI-ID Vendor. I think that might be too tight.

If we are going to define a "vendor" / "underspecified" /
"experimental' / etc. device, please, let's define a useful extension
mechanism straight from the beginning. The UUIDs sounds like like a
"least evil" compromise.

-- 
With best wishes
Dmitry
