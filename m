Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443351;
	b=gOnUadDPicaUoMF0A0XDCMhKACZSZjVayOmCEnDBpj/1vzVjjNPkBgViMwkFfAvhKcYK
	 H2JlPo7wi6fw+LPmPUCN2zJh0vFdncL3feGD9I1tjA7khMsRcMxQE73cwXBd3WkWRMgt8
	 jSf9hq0EwY4Z2vr/0fu38tD37sEctTaiyqr6eQr4dXJ64B/YCWvtTvFbU5851z63rNEXb
	 VLIQePlW7EyinDZZKnoJj5zcYBSCzSVkV17tHo5ZxCDJG+CO3KAc0k48N763u9SsjAdZT
	 wE44SIrbfAl0/n1z1k0y9QxlF2gJjzDzAK1bCn4GWRWevI1ESWONjNUJTJ9vG/aWSaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dAc6Oz1AM5quC2cdcQ7GazF2yQNFNPGnGRrtymsannE=;
	b=IEAvLHtE7e1tyaWCU+8BScMeTxwllgrbD283DK1ylN9cZU1RK+F0e4z7M7DAVeOWWMSv
	 dKuVMG4XcE6uMhxzbX88AHEYLooFD6LoqX34oGEIotFI91ugWlK90hXZj1NEC0B2B6wtP
	 /bj0ziXcCRrNm4SbxPGWZ0Egpywm5MVx/X44vYdRfkpYFJiS45JoOIDrenyrb/x/E0GNO
	 duRo0OocZnRQo+M42vVjPV8v/qxqat8EDvuPVtmzc8H/aPykNhmfXHPrTMxddj9Q9bIkd
	 diJwUl17mNJp2BTs7j9nqMfR0N2XJmpIAGiczFS3zA7FsXDhwODMOaO+woaZQWELyyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F5UUUWNW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVk9EtMJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 507E7606A327
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 17:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 507E7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F5UUUWNW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVk9EtMJ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFooHc2893165
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 17:49:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=dAc6Oz1AM5quC2cdcQ7GazF2
	yQNFNPGnGRrtymsannE=; b=F5UUUWNWcJ7QullCWjBBiwUj/MIJMSIWC40mLf6V
	ECKIBFukrf/dp8bzxpCfQKQ1Bo8GDVKSxWj52GF+cO1lryPK5c1xJFjiibgaIn6Q
	XsBY+Ob+HS7k/NiMhgGbu5Pabbss1QqNTDH2lDB2gVpSyqMQluPgwGErdx5BTzq1
	fA8aMiKabFmN3vIq7dWdpRMob84uW3bfcOdsZ6UMwoLTHGzvkrLAZkuaNCX1HOMc
	QHklqmmGNV0GXsg51lWlxT7X9Th3Vet4aaPCNByYTmfuZz92cAULN1G0DcoKQ5V/
	lWhvrlhiU5R7FCl9SxGAqu3ivQSdiez9n08SXOR+kzM1zg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9crxcg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 17:49:07 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5363b06bcb2so37543831cf.2
        for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 09:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797443346; x=1798048146; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dAc6Oz1AM5quC2cdcQ7GazF2yQNFNPGnGRrtymsannE=;
        b=AVk9EtMJpzKVJf8BrqhGYiKwwNG7tZnnyYzENxxvfCEl4GBXtWVjJeOjc2kiNMgtNi
         /IFpIENhloVat/4FcqIje+Gat7xCiDp4ut3TViszxqN8QSrzKKMlj4YHEwZbMDJOiNA+
         KHxm9BreYnjraNvpwFp/ozKSE/WeWNxxbMn37esuKMjWzhPez54D1m5rjQ22f50TkDUs
         AgfdYjcL52PVXJbuppPEAQzGFaSh8s3pJzi7xrPLu42KukLtCwgnL88NJ1qqUSsRjdRC
         fRYf2ovg1YIFh7YexV1CXommXUQtboq8izHzXM1g14KYjVCxQpjJvt2vY+8s7se4USHT
         n+/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443346; x=1798048146;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dAc6Oz1AM5quC2cdcQ7GazF2yQNFNPGnGRrtymsannE=;
        b=oJNco33L45LW1Nj/UFIbhhXB950GLXKkG0mmVz6UwL14WmnLe8GCayStbb0CFu0eCS
         GeLLk7OqJ+SdTnymc7hatptadt9NC1Kk4erAlwKkkON5Y3wMtYjISC68j9cS7KU3uVcd
         uIDGLDF9h6q3DVz7ehaRprD7Xds7aq8gr3f7rPpcGQQ4KKtSbDP7Od/wJT5lWRlYWTjv
         AJwVQQC8K2Yqi+PnhRr8FIkwuuXbjJiLKYyc1Rte7gmtE/nQ6ljfqoLp1PTCvtvEfS42
         32oNV0cBJprIWSG9LhRMe0DhBvfFZbrYbhC8Q6Bd9p9rGe69Weefog0JbLzo+rZiQLJJ
         ydDA==
X-Forwarded-Encrypted: i=1; AL+hErF9fbJdZgB5q5apzTD0ItXXDr1PIwae55tlaTxwfROQ6LqnlGR5FDv0DFFR6Dm5FtwDID2Dmib4PSbCpigF7Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uFnEkH/mvJ20oSwgtD3l4YSPj4i6yI3teigWn277cj0r845G2ZW
	euSGYPAexk8+I16ENqjVRutT9SWgFVhUvsolibjTyMPdoOweaTYEBD8orDD3OUTNG1azbpJ4Aei
	6BtXTXk07qdeKGay2Or4/UYWZaGuKU3ECGDBDDYfTOr8VqQFCanoH0uMxKFewTpMaN2d/IQ==
X-Gm-Gg: AZFdTZcXwldaKWbxahxzgpTLft4huZl4Xk0Kd4p1C4IhqbLt1K7gfPMNufH2MB3wwts
	JpUmwfmWm0K5fZKghg1UcI0iKdc9JAHRvUJazpXxgx0cr3vdjQN604tZAB62CkKdwNU4hcvs0bi
	lilzjOn5Tptnh50c8hg2/asXxBsARZZfniNC6up4KCcGGYX6QaAwffM0X3VTQ3EuLSo4E+WPKIr
	OiMCknKXHTCIC0yjxCKwCC2tXm5Scx66uoTi2Bj6/Z1Xqocf72Sh1WXfguc2h5K+VVDk4q25Fm7
	f62aAN6LPmyF+pSlnexx7QECcaOQdgr+0kxeZGZeaIWlfbX5MKQ9uIelTwcZYMs9QKVTrA0K2mz
	U3qTcnRQJqWVmvTUWJCXcEOIJBn3x30RTWqrkRpuXPrcqfjVtVFXOF3WipsBb4HBbAGmcuHIR8O
	Q/lGvoM58ziAQSudFKWns=
X-Received: by 2002:a05:622a:1aa5:b0:536:61d4:cc6d with SMTP id d75a77b69052e-5603de0afd3mr60044601cf.53.1797443346110;
        Wed, 16 Dec 2026 09:49:06 -0800 (PST)
X-Received: by 2002:a05:622a:1aa5:b0:536:61d4:cc6d with SMTP id d75a77b69052e-5603de0afd3mr60043981cf.53.1797443345468;
        Wed, 16 Dec 2026 09:49:05 -0800 (PST)
Received: from QCOM-LDTZRie9bq.na.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm98230466b.64.2026.12.16.09.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:49:04 -0800 (PST)
Date: Wed, 16 Dec 2026 18:49:03 +0100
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
Message-ID: <ayLN-kh8qp_MSsnV@QCOM-LDTZRie9bq.na.qualcomm.com>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209211224.GB82825@shajnocz.csb>
 <axp6HoPmvBaWgfHc@QCOM-LDTZRie9bq.na.qualcomm.com>
 <20261211213841.GA813336@shajnocz.csb>
 <ayJjOYF0QyWtAF4q@QCOM-LDTZRie9bq.na.qualcomm.com>
 <20261216111340-mutt-send-email-mst@kernel.org>
 <ayK-fcqdGCiu-Xgp@QCOM-LDTZRie9bq.na.qualcomm.com>
 <20261216123744-mutt-send-email-mst@kernel.org>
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
In-Reply-To: <20261216123744-mutt-send-email-mst@kernel.org>
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22cf13 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=3Vc1jCqB8scevLDeNboA:9 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3MCBTYWx0ZWRfXwT+UUSqSOWlt
 Bl356ieojsfzf2FrD/ZyIzg+Md5RUBXcGzP6wo45uIeHJwdeIqEsHhBQGIn4vxAnrjpoOw4LbT5
 Wcm01sepWtqRDFCBZ/arjgGdokbJeyk=
X-Proofpoint-ORIG-GUID: 72_Ns6quf430H8ZwnqHGUX9EKq15WtYc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3MCBTYWx0ZWRfX9x6iIsMDxi6R
 h1Wy87dYLMyKljUmaEWjn//G6Vami4hiC+VKQyvH+EJuQ8jcS16yjRbjHZvXslB9U3qFL6Ea83D
 mx8UVfJLLA2fv/hAK22w1fu3QbOHd9Fn3incRivDBrstRz3CkSDBppJyvkyF4plEa6LfydwqhAv
 UDFrxn3ESpX3hiYJblY8cBEXNWQ9ABSkiG3TNzZisyf7GX6ehoXwFyl8/IpsXHeRRPpOekroeQZ
 IoImSp4Gl5/H56YinbHEWo9UO81QLAOK3ZxDVRzHdutmtQ43q7ILnllvw9m8CTRWqXyMcz5rzGz
 PuKRof9ZXtQvlA7dJl3MS/CDWSgjYZGT5EOhoiz87YLl9RW4fAXlq3mv6LOmpvYuAbwWUSJmQ4t
 iqRrDyYlzYE1J6HaTi7ejWBnrie5bxVrE51yDQntFE5MHmnRXKcpw2dD5CSrZJI2Qte9+icyof1
 VzCmHTPuDR9yhCgKLPA==
X-Proofpoint-GUID: 72_Ns6quf430H8ZwnqHGUX9EKq15WtYc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160070

On Wed, Dec 16, 2026 at 12:39:06PM -0500, Michael S. Tsirkin wrote:
> On Wed, Dec 16, 2026 at 05:54:02PM +0100, Peter Hilber wrote:
> > On Wed, Dec 16, 2026 at 11:15:33AM -0500, Michael S. Tsirkin wrote:
> > > On Wed, Dec 16, 2026 at 04:40:36PM +0100, Peter Hilber wrote:
> > > > On Fri, Dec 11, 2026 at 04:38:41PM -0500, Stefan Hajnoczi wrote:
> > > > > On Fri, Dec 11, 2026 at 10:06:32PM +0100, Peter Hilber wrote:
> > > > > > On Wed, Dec 09, 2026 at 04:12:24PM -0500, Stefan Hajnoczi wrote:
> > > > > > > On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > > > > > > I'm not against the approach in this patch, but it's a middle ground
> > > > > > > between the an in-band identification mechanism and a completely
> > > > > > > out-of-band approach, so it would be helpful if you could explain why
> > > > > > > the approach in this patch should be chosen.
> > > > > > > 
> > > > > > 
> > > > > > The original intent was to keep open the possibility of using a UUID in
> > > > > > the configuration space for identification. But as written above, I
> > > > > > think it might be more acceptable to use only existing in-band
> > > > > > information, the Subsystem Vendor ID.
> > > > > 
> > > > > I'm glad you're investigating in-band options. That is where I hope this
> > > > > will land. IMO the advantage of in-band identification is that it
> > > > > eliminates the risk of problems when multiple vendor-specific devices
> > > > > have their own probing mechanisms, which may not play well with each
> > > > > other. It would be nice to have a standardized way of doing that.
> > > > > 
> > > > > Stefan
> > > > > 
> > > > 
> > > > I can add requirements on exposing and matching the Subsystem Vendor ID
> > > > for the MMIO and PCI transports (where the ID exists), assuming that is
> > > > not considered too prescriptive on the "platform specific" behavior.
> > > 
> > > We can ask them not to bind to the generic id, at least.
> > > And explain this is to help multiple experimental drivers
> > > to coexist.
> > 
> > OK, the driver SHOULD NOT bind to the device irrespective of the vendor
> > ID.
> 
> and MUST NOT bind to 0x1AF4
> 

OK.
