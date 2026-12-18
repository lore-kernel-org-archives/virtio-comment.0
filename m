Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631539;
	b=AiWfUtRouSnWlPm4IjYXJUec1bbcqt8HFNIsekFjhKB/qjEyYVS5TMKfSwElRNvY0uav
	 2oSmDkUxqON8B0p4gxdaXEHcPxYo6wH6qN3jPebyxPNtbtrkdQ8iBaPcSgKObh3hP4mBi
	 Q3brXlb4paU+h/DUKYnJXUtAZBkCkLC6U9DDnoa65DyGhH7hZgTJNLv7Zu0qzF4camybD
	 X/IkTxkiR5var0dKWNYINlV5UjDgFTyeuBH8bUDSBVldSBJlWNraPapru53icNU+/L4pB
	 9MSV07pOndUVSlj2HxBg4RJXmtM5QsjBFPZh8Yz9dh5atl32qZD9D/tr503CbWzVqdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631539;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PnsVQTBpWveRuhEq/Ui5nrfqvBCdSrsWyZtpJc5hJpw=;
	b=In907ggmAifRIQeYkiXhXxVfVSAtkD5QQaGcYlvmAP0XwoOn/SBmi6nbEEPD1EHAmXsV
	 Nq8DhLd9R3dD1DXQ2ICtZXEnXISDJYw6g79bs2dbBVC19Urax462K2W2Etsszc3+48Ivm
	 Gd2ymzlO9sCs1cwHcxEVoUgScDDNPak58/mX2ryEKT7n4/Y1YExfyxz0ticrDfzSKa58j
	 Gc9pcppSqNZDehwez4bz9GNeYHOjZ8sesjzw3RJzn2UNKWCaGJJWVZMU64DM4LnUJJEAj
	 qMGPloo5mavBoekEFOVfvfk+RPJOr8ivJSdcmmmdU0DmiX23mZC4kElssbhds+g4wWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hDInCl8p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDYrrnNt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E87606A32E
	for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 22:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E87606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hDInCl8p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDYrrnNt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQVGG3678708
	for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 22:05:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=PnsVQTBpWve
	RuhEq/Ui5nrfqvBCdSrsWyZtpJc5hJpw=; b=hDInCl8p4/n4fnLQxkx8J3O3IvT
	STk7OU5wwBNNOHEoHrykiDTSeLGO1cGmNUlW1jlOYHtOCKYFo3uBnCo1QEpKwq/8
	MlKrBOL6f53+CKIPHO09ohtqcyOfyfaGSDQ2XGn0Uu/6bkMS4iS9h+Q0jWFQZE9Z
	Mzs/lVvJEsy+9G9GidlJ8uwIJiOykeoRllOolTk0FNYuEu0fSmw2H/+b4mA2RKYL
	6YzWakd9lzlAUUVOZaw25FVQHmn/VfwPNPh9iAMs54D2Yeu+vsGrakC/eCS9kwZk
	8gAgHjofMyUgrCHy3GSw+EkscoObzkfuNztLmBOvOdx6atPvONjE+M+sNLQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf12u1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 22:05:38 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9493e89d4f9so411723285a.2
        for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 14:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797631537; x=1798236337; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PnsVQTBpWveRuhEq/Ui5nrfqvBCdSrsWyZtpJc5hJpw=;
        b=YDYrrnNtpALt11v6N0XhBYSDC1bkdVWxXxW4/yLPnTQ0mRk5wKUriO4ogJX3145ImT
         2bXVlk/wgrBBUsmn0u6fkNl2/f1oCwGpy40ZFnvex6DR+OauyoEMNFjpZkvg1TudCwqz
         ixUYU8p1bi/f8KJfs29O5ULExzEKmE09mJA/eyWDNDhpkRMl0Yin4h5UBja47yv7at1j
         zBsrteNApIRaLxDQAeT3guNLGiWIc2BV3GzlaWPbGrlrrAG6k66f/Wo8NMzqMUX1akp1
         hqoRypJCMhChPw9Zc0quBWQP4FOEThaTYJUrDJKch/+LoUopr6IM0KNszxM7ot9rBuLm
         2uLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797631537; x=1798236337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PnsVQTBpWveRuhEq/Ui5nrfqvBCdSrsWyZtpJc5hJpw=;
        b=HIhU/BaBOPHkW2EvLaflrVtz5Ozlee1jkIS2n3ujKcDaiCwYTRvdRylvzkMV9RbtMm
         hsb07umLq4r2F2wwKW/J7VpJD1CyJf3fOMKrzLAr6ryWW+VLJsbj7YhMLec711jyOkaB
         spYMtjXi4C/BKBergmvKoZZyuQ0mRevbjKej7JmAXgIoVN2ZG4ySW4mhptl0adhHT0uD
         RrH7j5lD156uQTT9u8QsE2YFBgEbLiA/7YsSSLNg+DtDSHshsa2zG98wGRYVcH8Rl1O1
         9M0Ctn/8/IHAYSamU4z2tUyS/wXSwxe67phfmEYOhHEbkaMQmZL4c2b/YQ6RcmkixyTX
         h3sw==
X-Gm-Message-State: AB4q+uErYo8uGPvbO7lh11DmmscOcdfhpX9RPdVaLyAkN6R2CWCrwT8P
	Mb6WxvKdejN3QyQlw8ky5JweSkEZBuywkog2JhucyLud+NZSUXrKKKYqAgS1WqkFHX6na8v2S3P
	00gbSr+I7M3LiIOFxIzNgy0TFn2P+PcJRytPwyVGJla/XqulCAOuWROAlI6BRPJvIen7lw7blEc
	+ruA==
X-Gm-Gg: AZFdTZfliRnd3Z8Gxpd9ipU9SZ3gy2k5zjCmgR6Idjd0u9hRC4hmTG0JXIxyhl8YN4Z
	NcYG2gJfyaX+cy1kLele0v2xvvd9atxBZRy4ZALVZ/2qauYYxS+JP7qhJPfO3MZB/UCKaCyl53R
	a5vZ1x9gqqwhWjP/+46ffSTHMBQ8pZp3uoGHj0yqSD8EV4GFmKzKbFkHsUNRIt3EXYf/5qQ2Kaq
	cHA1LuvpLO+2WkfQWEHII6PkPRgJgdcopC/s3u7hN+Og3bVRbRUH/U3YRHfoHWxKcm7bs8XZX02
	nJCUP9LkK4kbnmaaAg+3OGfdsc4d8LwQ4ucfZDfd7tDALp6Z2enYlE6zh/cMmfIJ0Q8W+JjjSvk
	MF3gkWshGbEUIPHYtXgQvERM5sU/HFTgCm3nn56VEJRx3WGFotbKPx1pNXB3nPT6kpwIKjdQ8Cz
	hXuy+6lYo7eGurJyY=
X-Received: by 2002:a05:620a:5396:10b0:94c:9c7b:914 with SMTP id af79cd13be357-94f11d04f0amr945373385a.13.1797631537363;
        Fri, 18 Dec 2026 14:05:37 -0800 (PST)
X-Received: by 2002:a05:620a:5396:10b0:94c:9c7b:914 with SMTP id af79cd13be357-94f11d04f0amr945371385a.13.1797631536974;
        Fri, 18 Dec 2026 14:05:36 -0800 (PST)
Received: from QCOM-LDTZRie9bq.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aecf5dsm68026435e9.5.2026.12.18.14.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:05:35 -0800 (PST)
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
        Albert Esteve <aesteve@redhat.com>,
        Peter Hilber <peter.hilber@oss.qualcomm.com>
Subject: [PATCH v2 3/3] newdevice: Recommend the unspecified/experimental device ID
Date: Fri, 18 Dec 2026 23:05:25 +0100
Message-ID: <20261218220525.18995-4-peter.hilber@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218220525.18995-1-peter.hilber@oss.qualcomm.com>
References: <20261218220525.18995-1-peter.hilber@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25ae32 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=W2NIuTtGfVwxzzAvVj0A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA4NyBTYWx0ZWRfX5aw/7MLFiCB6
 dRv4oKOzwFvf9NbN535ROLgyKHC7rNRhjGoGw1MKC/gp6B+BQh5awsmTsJxeFdz/BaswfgVYNKG
 4fFQklJZm0ds4PvxS6t13jwb01UIq6o=
X-Proofpoint-ORIG-GUID: JfST8btAFmUUX-CQ0C4EfQleIjh2ETTn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA4NyBTYWx0ZWRfX5ULw9eOaL9eM
 nzgR0rFLyXjtH8JioT8eulwQGWtKj++9jZWxS63Il/fWMLHivgiPw7hfJRsgFU2K3w9MlQzqMCJ
 DbHp98HGMbGlTPuoAK923Ioy1N7/P2teIBuIPGfFeAEWZOh1CcZZZpu2uM5+jM4bm+IB1g1O5Ye
 y1jaBVixiHjosMBckNLVbh+YufulHjIx3JG0zx/R6HsY/3eMVhAOU3fRijVKP4YPxZ7T1woze/X
 tez03at/cVo7Q7AcQkIFvpBTFdDt4xnU0q18g6V/0zTsDtijt3uG2IpsHAhKN8huls8nrMLt6vU
 Fo/399+LOxYAbux0TIoTAsDauWxuX8QuBVE+czVmQo+3C13Z4Irpe1KWgF/bA8+bZPRBtto724/
 H8Y/vVPP9rB8tP7JcFWyxV3OTLvhDeTKNoLj9SkUjtOAs6vNbqhi3jIThPRFKstnuUKh7vmLWFP
 o6sf1wk2OtJsUOjdH8g==
X-Proofpoint-GUID: JfST8btAFmUUX-CQ0C4EfQleIjh2ETTn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180087

The recommendation to use device ID 65535 for experimental devices does
not fit current transports: the PCI transport derives the PCI Device ID
from the device ID, so drivers only match device IDs up to 63, and the
CCW transport has only one byte for the device ID. Such IDs could also
conflict with each other.

Recommend the unspecified/experimental device ID instead, which should
work, by platform-specific means, on all transports.

Signed-off-by: Peter Hilber <peter.hilber@oss.qualcomm.com>
---
 newdevice.tex | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/newdevice.tex b/newdevice.tex
index 4a71beb5632c..3e26921a7170 100644
--- a/newdevice.tex
+++ b/newdevice.tex
@@ -32,7 +32,8 @@ \section{What Device Number?}\label{sec:Creating New Device Types / What Device
 virtio-comment@lists.linux.dev (after subscribing through
 virtio-comment+subscribe@lists.linux.dev) to secure a unique one.
 
-Meanwhile for experimental drivers, use 65535 and work backwards.
+Meanwhile for experimental devices, use the unspecified/experimental
+device ID, see \ref{sec:Device Types / Unspecified/Experimental Device}.
 
 \section{How many MSI-X vectors?  (for PCI)}\label{sec:Creating New Device Types / How many MSI-X vectors?  (for PCI)}
 
-- 
2.53.0

