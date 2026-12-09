Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819912;
	b=0Lf7kI+sqyLDc6m+ydl8pA57rrQ+qWXbWioWTySqeUPjd78ig1SBqpPedP+Fb/t/C0cr
	 BIPsxLhXhkWqng1WeUZMrr0da0CWyqjBAbrooeCvrQ5PFYfYSjkudAuhq5RxOj46WOgnk
	 1jcuLiCWXpzNw+xlbLKyrvL2cqCuarDFVXW6se0WgeNr+b8+0GgbGzowPtdCwpGCOIr81
	 HCvnYH1eP9OTHQvhsybhc3vfiszitr+fAGJo0yiDIvCSRerzDiFIYP0duPN+KvVX6e/Cz
	 yICLNV8Xcq9bG/8xzie/E04YTvuR814P5BcYiYSS5WHWb+xxEDYguUggzbjQQZuy4xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=oM6i02rgA/UKSwbRRBjsFguq7cpNW5L2gtI/gpceDtI=;
	b=MZD4KMnoYn0zgE67DBfgVWKuETKgWCuL3P6S+HTLTkbhM/xSfYkA2VrOBirQsO6H3EAt
	 OwBttXXHsV3rmHrYvuya4yyz/fi5dFUVtgMPgaJMlXtZNVHgA6Af9Y5ZckA3F9aoUEHn6
	 DpeWjdYGYLRVETHOdu3Y8dKh1agqQPpuq70QueCQXKgG5vTmClHU0ewWJBtG3MoxK2Fx8
	 HKz04VOU0nV8QVLzCuzGt19n806MHGwlzuKJVV8oUESpiohS9zxP6ABIEEyyyvOET7VZF
	 tzgNKv7yAc5bjX0mjqukNUL8bmVB7yoV856R4IQcVNncguVxJD+eSpPHcAKOuN80buw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="YsXPrH+/";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23790606A31D
	for <virtio-comment@lists.linux.dev>; Wed,  9 Dec 2026 12:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23790606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YsXPrH+/
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso5981915e9.3
        for <virtio-comment@lists.linux.dev>; Wed, 09 Dec 2026 04:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796819909; x=1797424709; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oM6i02rgA/UKSwbRRBjsFguq7cpNW5L2gtI/gpceDtI=;
        b=YsXPrH+/Szxzg2/BvdcYGMvNAbivLcXq0JHhHGywmM6g8Tb6GGYjyS5Rg8DEXzjGrg
         82ePvehm4x9X+Kof1IbX84b0EkgN3UvanMy1s5mMXxJGxHGbfFTL0aFLNnuNCgZPSQaD
         LHIDZoCMdnKpY06I9ikIm/tf4QLIUvhHnWUnZgEkMOG+xOTD56j+lv7Pwcm/UW6YQAD4
         wEgAS6ZHPTTPW5/LWMflSrg9pDTi/irgWt/t21RFm57hA1srtngU/15fXL6Ugsgq5oKi
         zp0L+nnk8lyAA4900ewSym7vo7wJsIzYh6QmkvxPx03x0iX83/277jBmB7Z6KtEWMGZB
         DB6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819909; x=1797424709;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oM6i02rgA/UKSwbRRBjsFguq7cpNW5L2gtI/gpceDtI=;
        b=Ae7VBo+/l2yyzitQfHkRrt9sfRmv5/9Og5YiFhkQiIOL6uHckq1tZ+UBL+4TVw/k0m
         dPatVSCVbwBmHnpz362KN24RKYOo9aMeE6n6I+xtUNLnZKCKetm3zWngr3kLqC3MfZJp
         7Q5lt8zWdYdFLpGYw6Y+PnaFdugbcSzsDLHO5ra8Q1DDGikYX+b44L6hIWPkoujSIICn
         u5jRMFerb6Dhpx1Yd6tf6k8n33yKPpQIVyJbZthxVQkdwEPDPbrK84fHETGKHlM4oRqK
         52e1F5MRmb3E+Jl7f8w6Ahpb5bG/rdOOzYM1M5HtvNsOhvzBm4ulvDnVz17LuOpQiDBK
         Nnxg==
X-Gm-Message-State: APuU4Z9OzdV8Zn2Um7XgxT2INNDtRQkn3SyugNx2+YTEbwaiEKKK6JgY
	aYsq1iJLLKmctlThSymICXCrm6dYVPjZMhAolL7pApXKIPWCAyq0BQG6xnMofSeAABg=
X-Gm-Gg: AZFdTZcfvIt3m0HJbCwiXg1l5HrTKQwxszHFY4neqGKLgi3+uMHaIUITL24A65dTIq+
	wMHzphrqxKjacpy3TYuoURdwu1YvGt1TXVvzlkmK6ewCZKNWSa7LJR2CIA5GQpc0VU+PYm7aWVS
	0HysJr9by9ePI2NoN8TP/Q2uHzRWoedx7zyuiPFb8xo6f5lyORHmHa4yAYUgB91q1xig35HKBTN
	MHImcbw9vXqozpzZzXiB0iIqzBuFJjOLtaDAzJIw7J1g9WHNo1bBZdGg2ereqFs0B89Krs1TqiN
	WH30DXyRJA7GAmrGtFOZy+zH/v6sY4LmItKKXIQpForNQ8Y4jlt7dKEJuvw/bEuTCk82dKyEyKl
	++1wVQNrhAZNOGMv2Y54Ic8UhpMKe+pjV6CsuBTNMsYrPZBH0YUYxv4Il3IWfcKuakBZiLiLljl
	8LjlEmXyNeD31e9JcY/6zJVD5p1GX8qCL+Ph7EcoK+vqIL6u9IJIc0Jx+YN4HUeJVHKEcyCAFGT
	VIfEJ2KtJSJ6JxHIJnQgVGQlZbNV7gefKR4ww+UJ/p1ruDTXp+cx4Zf7KuqYN0Gw0neTbLKs6Jn
	dYhXRc7+hKnY0rE8dAsEiRgLHg0WINJTl/YstWqL3SLAOpPlmW1q2lpy3MIUx+Xf2+xeKamzx1Q
	2ywMy+saLppNXarqvgQUQ23laI8dlasCbY70TzoXZ9Ry7qD0X8MtHQX/ePwKUTTW9N/VHfCLZ63
	hFgEeXVkbxaOGayqiamM512JPaR+xQ+PpByy4F7I1YhA54Lr4tALdGlJNSjTaJWgYgpNNcwQ==
X-Received: by 2002:a05:600c:4504:b0:4bb:6814:738c with SMTP id 5b1f17b1804b1-4bc0ed529f1mr48381135e9.22.1796819909368;
        Wed, 09 Dec 2026 04:38:29 -0800 (PST)
Received: from satan.local (ppp-2-86-128-127.home.otenet.gr. [2.86.128.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d3ee9dsm36588925e9.2.2026.12.09.04.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:38:29 -0800 (PST)
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH RFC] VIRTIO 802.11 device
Date: Wed, 09 Dec 2026 14:38:24 +0200
Message-Id: <20261209-virtio-wifi-v1-0-fdfdfe626f6d@linaro.org>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3bLMopLMfN3yzLRM3TRDc3NDcxMLExNLMyWgjoKi1LTMCrBp0Up
 Bbs5KsRDB4tKkrNTkEpA5SrW1AJzyQel0AAAA
X-Change-ID: 20261209-virtio-wifi-f17717484496
To: virtio-comment@lists.linux.dev
Cc: =?utf-8?q?Mitsuya_Ikuya_=28=E4=B8=89=E3=83=84=E5=B1=8B_=E9=83=81=E5=93=89=29?= <mitsuya.ikuya@jp.panasonic.com>, 
 =?utf-8?q?KUZU_KAZUKI_=28=E8=91=9B=E7=94=9F_=E4=B8=80=E6=A8=B9=29?= <kuzu.kazuki@jp.panasonic.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Johannes Berg <johannes@sipsolutions.net>, linux-wireless@vger.kernel.org, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2271;
 i=manos.pitsidianakis@linaro.org; h=from:subject:message-id;
 bh=VYqBDGJQcvt5IlKYOwUxcdDOrpGxqEsHF+zNU2pvbSI=;
 b=owEBiQJ2/ZANAwAKAXcpx3B/fgnQAcsmYgBrGUvDUNbbrb8l9cHBjJfY49EumME+KxidKkKZ7
 NAsZ9g48wqJAk8EAAEKADkWIQTMXBtORKBW84dwHRB3Kcdwf34J0AUCaxlLwxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQdynHcH9+CdDgNg/8C8d4Amvn3gTib7otJ7wRE+PF+7Hf9E6
 fh/QNiGdaW82Qz88X/H61EoC8GzAWwZXSvxecUnghT9aiMl7yUerweYLJCo5ThRQpGKfobLMKkX
 vFwk4DJIAafQejwM4cFkzRIfgvXJz0KuxQR02zfue1U2kZduTyfZcbIIPONkC0jQmF0f0BnlxIZ
 AxLQrIEEo00NOUQQ0iWadvOizu3kq5ocqn9XtSDF7FJnGPzh2ZzyDU6Xo3gK6ZwuSveLeVusv3i
 CqDBiWHD5BEgD/e/Ya3LUyCz10gHGycFFAkH/ov/lXX6fzFBQE7NWuFjl/yIcZiD+DtFZV7winf
 pDV8COenx4hl8JtGJ5PfLYepsx//7yEMWZui431hrf0Tr+IE8SK9venF25PctDWMS1m5O9Mc1ck
 gstf+58oOQwjPS34cSzRdneM09K5KCr9eycCTgvv17FzQkOErUTQgoLX4Ssqw8qLDEXzyuQhnzo
 Kxm7Yz6eiyxx80jqzb457qN5HLwWMf0oi7nZBQiL45T6iuYG2a2Clg+rKE8Zgdr2tmOPU9Ug0ER
 N8FEso+7J80WcMEuwVdNBG/mV/9QPpqUyUh2bjrTEH3Zw9quI6ojb81gPlkX9wbXPCMDooqKo0N
 tI7F8ZVMF8+noLntakQxrOVji1DoIIR78V5NpzA42fqGU6VnVzUE=
X-Developer-Key: i=manos.pitsidianakis@linaro.org; a=openpgp;
 fpr=7C721DF9DB3CC7182311C0BF68BC211D47B421E1

This is an RFC proposal for a virtio device that allows the
virtualization of 802.11 protocols such as wifi.
It reappropriates the already allocated mac80211 wlan device ID, 10.

The generic architecture of the device operation allows for device
backend implementation to take many forms:

- A completely simulated wifi device
- A userspace application that controls the wifi hardware by
  communicating with the kernel (like e.g. wpa supplicant)
- A kernelspace implementation, such as vhost in Linux or an RTOS driver

For our proof-of-concept we developed a userspace rust-vmm device
backend that controls the wifi device with the nl80211 API and in turn
exposes a HardMAC interface to the guest.

Both rustvmm device backends and guest frontend driver can be found
here:

  https://github.com/epilys/vhost-device branch `wifi` (current state tagged as wifi-rfc-2026-12-09)

  Directory:

  https://github.com/epilys/vhost-device/tree/wifi-rfc-2026-12-09/vhost-device-wifi

  Usage instructions:

  https://github.com/epilys/vhost-device/blob/wifi-rfc-2026-12-09/vhost-device-wifi/guest-driver/README.md

We plan on also posting the guest driver as an RFC to LKML/linux-wireless.

I was able to verify its operation in:

1. Station mode by being able to associate with a 2.4/5GHz station, with
   and without authentication.
2. AP mode by creating 2.4/5GHz access points, with
   and without authentication.

PS: No LLMs/Generative AIs were used for this effort; I take responsibility
for any mistakes and/or oversights.

Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
---
Manos Pitsidianakis (1):
      Add 802.11 Device

 conformance.tex                          |    4 +
 content.tex                              |    3 +-
 device-types/wifi/description.tex        | 1283 ++++++++++++++++++++++++++++++
 device-types/wifi/device-conformance.tex |   15 +
 device-types/wifi/driver-conformance.tex |   10 +
 introduction.tex                         |    5 +
 6 files changed, 1319 insertions(+), 1 deletion(-)
---
base-commit: bb1dd2e1fe89b862f38f15873d835a698b196f89
change-id: 20261209-virtio-wifi-f17717484496

Best regards,
--  
Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

