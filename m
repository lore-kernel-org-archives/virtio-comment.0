Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813267;
	b=nKtbCvlbm9EYJa3i/rpkM7t4biC+1djYAufF1seYvihGw0z1sede5bpFnfA8STCzPx70
	 6ZdMFFXkBuYPNEZURsu0lY5smjKfAucdQgUYNJPuicnGDYNDNNNYU9gVI+2DdBpp8lbrx
	 D3GAOobPmfwn3cOjckdhuNw9SM2YnCS+sNWwHMRnmlKOK+HJvsfu9SAuAsbtjwk76Xn7z
	 URaTpZKKPbH6OSOEVK06GEbQC/LeOiNZHJQzjc7RMXNy6I3kNHwn+eNqgZJzqtT2BDrrL
	 8hSPYlFJK3O1fbnrdmfodW+a02fA+yTMWZ/Rk3WEtFpkWsjY6fDDAvhcHFVm8L8nVPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813267;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1YQNwCk0A0CncFmjRtnk77BWUULpYeT/+/2NX6Hl2aU=;
	b=JKVfJFyGSNlrTNrNFW2mPchKPNeWaCFuJyvu8hgjFarzD4b97jitYgV3yuwtkK1ZOULs
	 kVCu79duUmwb+YkDGQTqIxKO++lZ0dtej/G7IsZup/6Y87+wR9a/zoYqLgkWcxQUuuS+j
	 DP/HWBKVK4OBxGCuPs9jnQwW8nri+FKq2GUeYTPPh2FtYLqC4AUSv7C/pjCaLmwMCZtCU
	 kdajk96SyI7bO6/QLgoRP9gStCgmfAel1LjrX1Xnpm2WG9OVh/U66riTcLZdZnK79r+sM
	 sRyiynBn/MKET8+OhJc1mzwL5LYywJRLLxN3yHFBjvv+FkkcMfTRJgQ+G6KyG1ylM6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ua6cCjDp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DEMIMcnB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D163A606A31D
	for <virtio-comment@lists.linux.dev>; Wed,  9 Dec 2026 10:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D163A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ua6cCjDp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DEMIMcnB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASGIw1863739
	for <virtio-comment@lists.linux.dev>; Wed, 9 Dec 2026 10:47:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=1YQNwCk0A0CncFmjRtnk77BWUULpYeT/+/2
	NX6Hl2aU=; b=Ua6cCjDpkKk7eC5NQ7sB/7CSKdKn2r/6nf58LD0lZB/14wBYZOG
	FhxUUFzqbiIE9Vy5fOUM/4cLj2GaW2vdusTIBFSFWWK4YyifKxxR4vKCAhgREp2T
	OAfpg7BTMMI5JLNOB4sE42I/TlYVbWo1JIZN9DQKovd2SV64criAZ6aKGIY8iIbT
	vYJWarn1ccXurbOn7nEMxCbteg00lM0b9k3T22iNitH7vx/v/tlQDe08PGa1acFG
	N97lCCZEDLw+wWMSwctktY2SAu2tUz9FHlWmNeGcLBXuWGxZahKgwRDSL3HLOD41
	T3fis6nHnJJbzKCEN4Mde6WF+XsOmpbR6Ow==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererb261-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Wed, 09 Dec 2026 10:47:45 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e521df962so11272101cf.1
        for <virtio-comment@lists.linux.dev>; Wed, 09 Dec 2026 02:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813265; x=1797418065; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1YQNwCk0A0CncFmjRtnk77BWUULpYeT/+/2NX6Hl2aU=;
        b=DEMIMcnBboMww8dPugrAnfGswTXvqw57MICYi/r0eFD0wAb4TNJf+x6ITtzwsPhuiJ
         7ORbWxOEI2Ha5ar+cjZ6txrNjMVoHhjFg7MTMvUXNGB51Nlf+bQ+TpJAV3mS5w1z+2Vh
         bFzrb2aI6FK5NqScir0YkRgjTPAg7cIQOUZlpNzzVpfTmnMFpQkK1/DgD8ESsS0roDAX
         L9Yn93iKp7M00E7vrfRE0mDo7++u1yJFK/evOazYQw+2klO01ElygqaHybtwlUK05nlV
         VyeJ1MLDYVWbQnpDw3smK/f2JJtRLO9IvsHCsmyRPn16FH3CKUfpjQaTMxjNG5cR/G/+
         JgAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813265; x=1797418065;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1YQNwCk0A0CncFmjRtnk77BWUULpYeT/+/2NX6Hl2aU=;
        b=aTed92+z3m01xUlVg2hkzb7i9fE0KXW8fWsgJG8OiphKtvosJPm9Qouya2SLr5jW8a
         IC1dBQ1VxNp3iCZlhE/uhfPpIpzFx7COICVNs64bJoV9QKs0MXK6rLVX9SDokh/3FB4m
         kpRXoGOHtqCovmzD09/1x04x17l7Pjsxox9lvuztm9DhGqd80j7bCKQNITfFPT5VRAi3
         ZXja5mPqqmTzIw9/0nxusS+08/VTVEQerkdmUjFgyiP9v/rwLowaDPJIcHqiEQ/48Xlz
         3eow5Pv5NkQoU1kU0QCU8cBVIMARtFI/PGK8LCEH2P09idtsRZkcUSEyD+iep/WxGwsa
         WHqg==
X-Gm-Message-State: APuU4Z/FkRwZUW7ynViKsDQJKlUzFftCjekrOPiiMGOLAAemdX8UBjyV
	h2sMkXQkxzSTWnzKt64r4KpbcReW4PSuSPB8spKGD9J+rjfBVkACNVMn0rX9MhaQngDTi8g8z1y
	gdmEkkRsDHVa3NIcipFAk2FGJFWrKHZwMHscj6k5SN44zTunf+koR+JdIIamO1+exq/0mKvuHvw
	Lgrw==
X-Gm-Gg: AZFdTZdHQX+A66yCWLs+Sc5Pv64dm11HmesbU0fE4v5qtMKox6jK2pWJUVhlWo4QKQc
	Hfuw4fHA2uk+B6eoQxpbowvhICLbdMLFu3VzNPauDn2BOmdiylCBUSoVhARgfd0rdqjiIlfpqsr
	5j78Suc516ewreM3DJbfEnH9OWUaggDvJa45UrZmjPupEzyLkgGK3N8beznMKj4E7R6XuzTH+F9
	hr8W2v/4suqaQvruH1pY79FDVzI3vPs0TBdiFiWd8lgjsh0cG009uGU8oV0Gn4cce0q8BBmJwgl
	s6W/kRFyIwpmxhtd2r/WCxJIceF6doQfMmblLXo8vss4Gyz+0PakaHCE34cjykRD3Pa6L49AaE7
	KKW1MQjZUoYT55W0wIF4rtao9bPVErmDokixzm2RmUYf9JdZpHGn9QfT7EWsEErqeBVPhpoTkhJ
	TC1RY+
X-Received: by 2002:a05:622a:2b4b:b0:55d:b673:cbbb with SMTP id d75a77b69052e-55e7da41df9mr25493171cf.54.1796813264695;
        Wed, 09 Dec 2026 02:47:44 -0800 (PST)
X-Received: by 2002:a05:622a:2b4b:b0:55d:b673:cbbb with SMTP id d75a77b69052e-55e7da41df9mr25492721cf.54.1796813264017;
        Wed, 09 Dec 2026 02:47:44 -0800 (PST)
Received: from QCOM-LDTZRie9bq.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11da3e85sm37497055e9.9.2026.12.09.02.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:47:43 -0800 (PST)
From: Peter Hilber <peter.hilber@oss.qualcomm.com>
To: virtio-comment@lists.linux.dev
Cc: "Michael S . Tsirkin" <mst@redhat.com>, Cornelia Huck <cohuck@redhat.com>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
        Parav Pandit <parav@nvidia.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Matti Moell <matti.moell@oss.qualcomm.com>,
        Jan Kiszka <jan.kiszka@siemens.com>,
        Stefan Hajnoczi <stefanha@redhat.com>,
        Trilok Soni <trilok.soni@oss.qualcomm.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        Peter Hilber <peter.hilber@oss.qualcomm.com>
Subject: [PATCH 0/2] Add vendor-specific device
Date: Wed,  9 Dec 2026 11:47:05 +0100
Message-ID: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX6I/TUxRy48Tz
 /SfritBwQcn/NrRWIUcrSbs+Hqv0m8duvFzQs0odnzRD/ESBPBtpygpRzD2z2dVk7IC4fqjftjc
 uU0ojHa7H9X86/r56HYIvvHuqqdGjebfFw7QVxBNAt92gZH1/ahEhp68t+zimN7xsvv2mBrjeP8
 u+oU/1jUEKBAWSfvgLFUpSrk+mFEy0ZTv9CBqUDCRFL2xwQ3Fti0xhH5mOJsjMbFlktYj/wAla5
 j+fgi9fDqyhtWBMXtQgF6qbcvndyotzp2Zn7QeGUbHifEw+bVL9WRL+NrLiE5YDfYjzGZ1dz+mh
 z/8dlGzClTScf4JNbX9bQmyRx5xIyscsSoAFzbgMsvvydsWtMfLRsmpHs+V0ypapplaKlsOlqAR
 vfDvlhqsZaQLht48SzOgC906EbegDPvd5A+SLCPj6qrNq1RUBGVQeOZH8C31EsthPLlJYkYiv2I
 nZ2DomQ2v0pJZDtA7Ww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX+HHvs/aoBBSc
 lWcPfdMpxXZTb4nFeXzN1OZwyCZkPe3IRB+i8S3JwCdZxoaeJRuhkdXinghHVRWmLPR6MT5rDa6
 7uKOuagH0iAIK5lJrsOMLNPZxhxVaQE=
X-Proofpoint-ORIG-GUID: DcHMVml1DL6ggvS7i71yX8eSc6x83BRh
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b1931d1 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=eJqlfArth77X5_zVQ3AA:9
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: DcHMVml1DL6ggvS7i71yX8eSc6x83BRh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1011 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090039

This series reserves device ID 52 for vendor-specific devices and adds a
minimal device specification for them, as suggested in the discussion
of the QPSFI device ID [1][2][3][4]. The series supersedes the QPSFI
patch [1].

The Linux DCP display driver series [5], to be updated, is planned as
the first user. That driver is intended to be upstreamed.

As the device ID alone does not identify the interface of a
vendor-specific device, a driver is not selected based on the device ID
alone. Instead, a normative statement requires that the driver identify
the device by platform-specific means before setting the FEATURES_OK
status bit.

Requiring the identification only before FEATURES_OK allows for generic
code, such as the Linux virtio core, which currently resets the device
and sets the ACKNOWLEDGE status bit before matching a driver. Unlike in
[4], the normative statement addresses the driver rather than the
platform, as the platform is not a conformance target.

This series does not define an in-band identification of
vendor-specific devices. Such an identification, e.g. a UUID in the
device configuration space, could be added later through a feature bit.

[1] https://lore.kernel.org/virtio-comment/20261021180031.7175-1-peter.hilber@oss.qualcomm.com/
[2] https://lore.kernel.org/virtio-comment/d4a11a65-ebed-41c9-8482-cf0ec94dce79@gmail.com/
[3] https://lore.kernel.org/virtio-comment/CAAjaMXZgKGWL0dJJSh74Pf20EezY8zPOsSg1aNkp_ssvXuP7BQ@mail.gmail.com/
[4] https://lore.kernel.org/virtio-comment/20261022091645-mutt-send-email-mst@kernel.org/
[5] https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com/

Peter Hilber (2):
  content: Reserve ID 52 for vendor-specific devices
  virtio-vendor: Add device specification

 conformance.tex                            | 12 ++++++++----
 content.tex                                |  3 +++
 device-types/vendor/description.tex        | 21 +++++++++++++++++++++
 device-types/vendor/device-conformance.tex |  4 ++++
 device-types/vendor/driver-conformance.tex |  7 +++++++
 5 files changed, 43 insertions(+), 4 deletions(-)
 create mode 100644 device-types/vendor/description.tex
 create mode 100644 device-types/vendor/device-conformance.tex
 create mode 100644 device-types/vendor/driver-conformance.tex

-- 
2.53.0

