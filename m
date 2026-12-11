Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023198;
	b=z9EtEgFM0aWqCbe4N1oNeqsE19Lr/PjjQ0s2IXg1xfHpDYBEYybKa5oilOvv/GiidHOA
	 gJ0rG8uHMe5N8gqSxii5tDvVAgK1s5kH9DP2YGZbUpmaX7BILwl8vq9uVeeNszjzO3yLs
	 SI37SJub86B7I3/cbpsc3APriYmw/6fBXNvZrs6SyvLXpdpnL5r7cr54knOSqbISg6o9H
	 922eLYyoguWHRCXuTdlikvWcdgBnY6fvbCT0V67bxio8wskOZNh+ZFiSx0DZUkvG4z6e1
	 eLnkRO7c7TM04gxB3ptC7MAwWi5nltcEIjIECYKDL966FyHIdP8zPMgr3vgscTgxzGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tZUSnNfT4yVTqXa2+qs4/b+NZSCmGuKU1SG73xxpyg0=;
	b=yKEIpkLar+mSsOACFPoCm4G2pOLk65jGCH3ltjZ6EyLoz+l2EphEojsqd6JLqzkD29ej
	 c0cw1HfV+VRC3xERCeFFifN6ehFA1Lcn9Rx6Tgwa2X/0PJSXfBIw6hvVilTDZeGCLFeyU
	 v4QHTpCyniB0EmIn4zUlDg5sEgwzoHZiYL1AXfRTHn3f1z/Z3o0auOrp5sJsnGmJrlXk/
	 Ag0gCvp5cMC3zpTVcyyjv7SIFW5WBIA6+7OPcHVtpXVPTnmIUW8cYDqybLgajiHku/sPn
	 e52b90tUJLy+H90Ma6Z3h+QzM3sePtwSL/hQSvpmvABjSAvB+d8URrj0a40vRoKVnkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MRRS9teI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RUriTQtw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C433C606A31A
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 21:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C433C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MRRS9teI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RUriTQtw
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBK7Qwh840513
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 21:06:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tZUSnNfT4yVTqXa2+qs4/b+N
	ZSCmGuKU1SG73xxpyg0=; b=MRRS9teI+jCFPQb47LZ2fB/44fL+oiH+fgr4pJjh
	dvis/YgKUspEtcSjtEIfhEYIjGuTMVyX51l8WKsGLjMwn4H2+WHxWs+U9LSsRrk+
	EQM4Uu8HY2IYeIygkkL+9AhRZAkdUtYZQeKyLrFvjfljhcRdBTfqVK9WCP0kpcvI
	/1rRdjxuYstOVKTqZXRPEX68kbIYZ77k42BkYg/lTS55dDuENLSQzJJMEzWfN4Oq
	fisQqUXjxUsm+MDHU14Vb1RImQZyjiGMTmiwMNZ5B53QinKcYQPR9kVRSN5ZOcxl
	UtlNwe8IDb0lODeXIpkPvJGOsjxIkcjkwxOvh4L67paxiA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp6brjq0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 21:06:36 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d7544d113so27672621cf.1
        for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 13:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797023196; x=1797627996; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tZUSnNfT4yVTqXa2+qs4/b+NZSCmGuKU1SG73xxpyg0=;
        b=RUriTQtwVOquv9ShPhNp57+2UDP/y5+bN4ivXnRkkrcPg10Yzv/HcoCy57cRYAChRT
         5UXePIWSm4KangQvTn6DhtFkjDXIAQ54x2/Zb0AlB+KHzaRlhhWh0BmsAeMlD0os+IWd
         nVpjdcm4EcS7gLymhsyORk+seT2GQ67FO/BEBoUSJjqa/v8gQe0gAsRFyX5NsFixq6fd
         ULa7dbq4RzFtVodqWZEU3EgHL55SXnXmXQWwseWPYMr4As4SHpbD35q3/3rkJe4JniQ/
         2Zr715n5wUWw2QJQMmkXzzQd0x1zwZrXWgwHmT+FSDAXuMgJhjg+7+sq0Hbl4Oti55bc
         lpwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023196; x=1797627996;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZUSnNfT4yVTqXa2+qs4/b+NZSCmGuKU1SG73xxpyg0=;
        b=oV9LMaLBb5QlKXKCcMkHfxdFYGGUfUkPKF+60Z1q+ttgcTtG2c+Gp3dqCNRkkv0ps2
         fyVbzIPKwLk4NZ3GbluhZaNYEqoaJcOecG+wSg0tVAagGy05Ew/qPce2RwhYcg78g/UI
         mQ3nd3CuFVc4pGVub+vSweH1MatQkToCt75o5AuEo7vSLOLxUUyjJSDuMdMUrUMDLA+s
         BOqpj6IkHXKJ7XY2u+86RY9J0CcQcQbXUFufh8pGct4ZNd0+ElLC0qHA6XDGn+Wlikzt
         xkFkfswRrJ5IZfAMoaGY3mKhRlFKxY21ll3st7qDQACFBhY9cxvth27HRFsU8lHC2wi0
         ljyg==
X-Gm-Message-State: APuU4Z/z2355sMFKqMeW4YvICCsSFAGaOqmSKFwV6UhK9lbXw5IS9AF3
	LQg5bPD6Udi3D4uNkqhc87mdsJ2xIrGJNk2P+4nM76KlQpr8ZoNAHryl2C/dwTWD2d7nGB4IYaI
	+d1nxzqORLQhJyGxdrwLi0JmRMf2CRqw/qMqciNGFx2xK5VC2nzf5jIsMrJhhZy4O+2yFNA==
X-Gm-Gg: AZFdTZehkmdAbmX0NFJjAzC+UGBTPMv+N1FljN994uDjglIYpz+2cGLmhdXKI308i2B
	Nl/15Uv9NzCnQDEzl4D9bAoIKJUKaqkIp6lspr7sEX14KCgERV9n4bj90ak2YJEfSTqQ28iz3Al
	Qg/1FOVQcgoNYnhlSMhd92IP+xZ6nmM2pp5nQ5LLCe1fqD5GdR/OpXwgz7GAfLqRx+IY+9Gbb9g
	WLZt3Lw3xi529VSFPqJv0U4lVRyUSJ8iuiS4q1uEtd9aeWJoUFhuhOm3PvuTTx6fRQQ/ViZSvUa
	njJ1ZFYtcl0XzVPqSmBElHJY0HaIHDeDaPUnQKnhxD2ne+/ZxZ05V3/gWNFVIwMVBZ2xYCzF/OH
	b1olxi9CTE5DqwOOOPMtPr1B0kixu5QXLQp29vcJINSlIT9LPJkzVv6Ylj7NeRRGr5JT/f6niqk
	K7ldgVHjlj
X-Received: by 2002:ac8:59c3:0:b0:533:2ef6:d98a with SMTP id d75a77b69052e-55e9909e58bmr71037771cf.29.1797023195800;
        Fri, 11 Dec 2026 13:06:35 -0800 (PST)
X-Received: by 2002:ac8:59c3:0:b0:533:2ef6:d98a with SMTP id d75a77b69052e-55e9909e58bmr71037281cf.29.1797023195230;
        Fri, 11 Dec 2026 13:06:35 -0800 (PST)
Received: from QCOM-LDTZRie9bq.na.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095051dsm123854866b.24.2026.12.11.13.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:06:34 -0800 (PST)
Date: Fri, 11 Dec 2026 22:06:32 +0100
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
Message-ID: <axp6HoPmvBaWgfHc@QCOM-LDTZRie9bq.na.qualcomm.com>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209211224.GB82825@shajnocz.csb>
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
In-Reply-To: <20261209211224.GB82825@shajnocz.csb>
X-Authority-Analysis: v=2.4 cv=EutHPicA c=1 sm=1 tr=0 ts=6b1c65dc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=fsr30ZIxeMWqK6y-ktoA:9
 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4NCBTYWx0ZWRfX0b4OEsHLu0K/
 p1P1vIhODOxz4mSRJJBYgD+d7hZwhuzGddS0AMcU9HU4Z0GWrYWjoqDH+e+7Wbt8b69uIBTTtwz
 oytSFHls4U1mgJ6c1AZ62iHuoCrW5I8Uz8udoUnkTH5BVaprTcCRXl3kHQ1Ijnff92X1kzTk1ws
 vqAQJnY2y/65yWb10CfpiLUWClQIup4itBLjtIXyHN9odjAS4+iq8UzL9NnkC45uAQagLPoRG33
 kK+vSE1fQ4nb0nEnh2h4Y3qMiZJC+FGoz5AZffYDP1qj+YIUHokuK0MD6Xml2aw7PTx3ycqm0IP
 927LNj4JEpAlFY/fU2ZpRp8p3b1YKxrUweH8uA5cU+l4T/3kTXarEfM+tOwFAeWoA5JkUY2rdgw
 1SF3luM1sWz37otedsDq3hiJhueQDdKPT4E/HJ29p8JJKZ/i1EFjtpJjxN2fh62LvfmeRNbrRUD
 x5PStSUNesHrIGgNZyg==
X-Proofpoint-GUID: QfHOkRAWF10A8VdlsOafMGnq2ftwBFHk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4NCBTYWx0ZWRfX14mIm248Ev6i
 kDJVV9q02WkTtJ2+YBxUDuKQC+o4eLy84xfVPy8DkGIshs3Y8EYIYx+awZnA4U8X6GzQ/8uoO/O
 sKFuGzKpNtgVS+vscUnm7RnPCVQRFlA=
X-Proofpoint-ORIG-GUID: QfHOkRAWF10A8VdlsOafMGnq2ftwBFHk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 phishscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110084

On Wed, Dec 09, 2026 at 04:12:24PM -0500, Stefan Hajnoczi wrote:
> On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > This series reserves device ID 52 for vendor-specific devices and adds a
> > minimal device specification for them, as suggested in the discussion
> > of the QPSFI device ID [1][2][3][4]. The series supersedes the QPSFI
> > patch [1].
> > 
> > The Linux DCP display driver series [5], to be updated, is planned as
> > the first user. That driver is intended to be upstreamed.
> > 
> > As the device ID alone does not identify the interface of a
> > vendor-specific device, a driver is not selected based on the device ID
> > alone. Instead, a normative statement requires that the driver identify
> > the device by platform-specific means before setting the FEATURES_OK
> > status bit.
> > 
> > Requiring the identification only before FEATURES_OK allows for generic
> > code, such as the Linux virtio core, which currently resets the device
> > and sets the ACKNOWLEDGE status bit before matching a driver. Unlike in
> > [4], the normative statement addresses the driver rather than the
> > platform, as the platform is not a conformance target.
> > 
> > This series does not define an in-band identification of
> > vendor-specific devices. Such an identification, e.g. a UUID in the
> > device configuration space, could be added later through a feature bit.
> 
> Why not add this right away? In the absence of an in-band identification
> mechanism there is a risk that out-of-band mechanisms could interfere
> with each other. While a virtio-pci device might use vendor-specific PCI
> capabilities as an out-of-band identification mechanism, virtio-mmio
> devices have fewer options for safe identification (e.g. without MMIO
> register accesses, which are not safe for probing an unknown device).

I think that technically, using a UUID for identification would be the
best approach. But from the discussion, a UUID in the configuration
space appears controversial.

Without it, the driver does not need to set the DRIVER status bit to
access the configuration space for identification.

So for v2, I would require identification before setting the DRIVER bit.
For PCI and MMIO, a platform could then still use the Subsystem Vendor
ID as in-band information, in addition to out-of-band information such
as device tree.

That should be in line with Michael's proposal in the context of the DCP
driver on Linux mailing lists [6].

> 
> If the identification mechanism is out-of-band, what is the purpose of
> specifying the vendor-specific device ID in the VIRTIO spec at all? What
> I mean is that you can implement a vendor-specific PCI or MMIO device
> driver that internally reuses VIRTIO driver code without ever requiring
> a device ID at all. It uses a slightly different entry point to the
> VIRTIO driver code that bypasses the device/vendor ID dispatch that the
> VIRTIO driver code normally does.

I would prefer to avoid this. Implementing a vendor-specific selection
mechanism without a valid device ID would also require changes to the
existing generic mechanisms in virtio core and transports.

> 
> I'm not against the approach in this patch, but it's a middle ground
> between the an in-band identification mechanism and a completely
> out-of-band approach, so it would be helpful if you could explain why
> the approach in this patch should be chosen.
> 

The original intent was to keep open the possibility of using a UUID in
the configuration space for identification. But as written above, I
think it might be more acceptable to use only existing in-band
information, the Subsystem Vendor ID.

Thanks for the comments,

Peter

[6] https://lore.kernel.org/all/20261026062229-mutt-send-email-mst@kernel.org/

> > [1] https://lore.kernel.org/virtio-comment/20261021180031.7175-1-peter.hilber@oss.qualcomm.com/
> > [2] https://lore.kernel.org/virtio-comment/d4a11a65-ebed-41c9-8482-cf0ec94dce79@gmail.com/
> > [3] https://lore.kernel.org/virtio-comment/CAAjaMXZgKGWL0dJJSh74Pf20EezY8zPOsSg1aNkp_ssvXuP7BQ@mail.gmail.com/
> > [4] https://lore.kernel.org/virtio-comment/20261022091645-mutt-send-email-mst@kernel.org/
> > [5] https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com/
