Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819914;
	b=Ekq0Df2MmpJJN70/tTuHMoWbD9VDY3yoweHITH+WRH/vCu37ws0JOOQKBKffCNBNYAtv
	 45mvDTykU1n/CXas78HjTNOFMnTVStaQer1ux8NijECnSaPV+Old6/scE+zM1oOaJHfal
	 xNIundTPCqhU/yBbmQc9XBFL01JVEHdwomYej5YakF4zwt/3/zVph7GbqWjCTHhDxWve2
	 3lZTnjMB1TkFXgR1yYVqdrAoezPa9VgvDmDwYKBhRT0y6DU34RLFBWIcczS9AkxIhMOkG
	 QOW4pYDR+Z8oac49bgRGoIG0lN45//IhR7SOh/rXqk/Eue89GmggvU/GZj1A1Nb07dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=nBP1F2Z7qRgVgZHUKWyV9qaWbuh6TN2X8VJYNYJO3qs=;
	b=aUOyfQyVDgdDLwrA0YnmCrg0/sfZC/MYWWmLmXvUuav0dNGbxxf3Ds1wHn9e2VZ8OigI
	 RT8HVnffmb6iWz28CXTe8obZGKWquN19KE3OHAzveCmH4Aa95YXU6OaY3hvxOwnlfpYCn
	 2Wh9b+mOul8pRNkqTdVahHDNg8BKSWFYSj7lUvQOl/SXemIngOE1ElKLZcDdPZgKmPbMc
	 2SMSHrABB2Or7Vkc/oOOnhKo2CV+Wa7KP0vThAgfCm29Kmxvg9+RWPS/LLUM6PV32S9Qn
	 Lm015R78m5o9heRrxABoojlqrpobv4pFUSAvgN5OPVJq63Eeq0m117GT3CFSHEHqmfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BBk20Fod;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C4B606A33B
	for <virtio-comment@lists.linux.dev>; Wed,  9 Dec 2026 12:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C4B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BBk20Fod
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso546056f8f.1
        for <virtio-comment@lists.linux.dev>; Wed, 09 Dec 2026 04:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796819911; x=1797424711; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nBP1F2Z7qRgVgZHUKWyV9qaWbuh6TN2X8VJYNYJO3qs=;
        b=BBk20FodQ+zre1WSfXa10+KWTIyG9sYq7iqzbAD1jPXCNppI0Ouwrzr+/08NkU171+
         uA+ke4QQi5R+voNWGNfB9Ir3xNxq4zCD+Gqnb8we1BSIqjGUN9GoC4i7lePRpc+ggVem
         hjNsgdwvcZ2HIiiq08LsojsH9THIwKdWhXzgi8HBrIAscwMPMcIH54zDOlf1Be6pzfYy
         HWhYT0K/XjKBRY0hyWplozO3TuGKOy/uPA2P3vqtR0vLWcaJ3dNuo0TEGbtby/3NLMwL
         FKSS+GapoiFGtB7xXyt+WM4db/R0ZmlGaR5L5csooZ27aVfnm2W34RxJSSybJ52N8xVK
         PTeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819911; x=1797424711;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nBP1F2Z7qRgVgZHUKWyV9qaWbuh6TN2X8VJYNYJO3qs=;
        b=OvMCwUjNaheAN5fxVgvVeoHJDKiNYN5b1ivzhCMSgq7ISHz4bYRGtLt7+LblczrmHy
         gFwnLaozfI7VvuF/O5YshHg3gvgQtFyRMlrrrPpW7KND+3nc9tWvVuN6ZZ55pYYCgTyv
         sU7aOD3vlbpHs4Zder95HT/ayD6cVKEBK0QczSO9bDaOJvU8DlURIddpXzLooeP9Ozxu
         1qvas0FjGMWyA+jIU1Q4ylYJOS69oQQvN4FymlKBLOxW1WXQoRIH8eB4xvp0Dq9Ta3rf
         Q1zdn0oC9Peodwmofn0dwesPFxASteZ711zd41tzElLj9EFkQavImDIWm4sHkLPmex3o
         /G+g==
X-Gm-Message-State: APuU4Z/6yxn5SaZYOq9aGYT1EETmJ7Bq3a/qySCkDzF1MVXAAOTouNWT
	49dBDSp1InBVT/RT9cpaBS08dCx2v61q5CZJbClzZW3CKVSs7u1psh0Oo9qUeOzKc+E=
X-Gm-Gg: AZFdTZd1xdZtwMX3TYvahEUhhjLB7hmmLIL/Bf1ltMg03AbJUwbaceGOu8k1zTqfdhG
	e96GTzvopzWcuWAFxtFqb1XEiD1HTyOPaxwRKparvHpXdQ8tACzCTEkRYJtalqxHDyEbdK8XyKJ
	SFmMGiVcWOiQyc3qX5o3FUMrajW2yMpHasH/cHalN7kvUOEuBnJWwugec04wYJOPojIro0j3eWW
	7rqT0OqgC8aw/etjCXas+b/LUhVSIXUvs0CxLZH4dyt94YZt0OIVDQlZTmw/Gbwya/Gs1BMk1lb
	uGQanvmDqFe1RgOVI1fAPG9S9UkXOlgerTVywdaZFr0NGO0MOAHvTPkw2CCsSPajvu1wwFGucNi
	jV0/fXOeFS0rwGZTT4D5SqKklPY/W+7Dt0OODVzWBpf6M3+WN/wK2YSyD6HXXLWkxOIMtE+cjV4
	wFvq1TFvfL33xP3ojSrpd87luLFBYPMEUyrBcSctYBRae1xTbN/mNe7K763MbG3AOEbx13+Jy8d
	cM+uMS2VO/EH5lWouSim9DduSPvHVlGIo3hsb3nPsa+Yvvfw6pFuEgYG2zptQEwVeiUn9RkInGL
	uHT7QJDSM/7lObEOQ0/lvQDBVI2RmlwiYjQ5KViIHoREsVm79+DVWTt8twEN6hDRB4/yzpGs6sl
	TyabZr9oO1nZdPvkKfwVNvnVCOtPIMrdWogErRB3m90vYhC+6bGXrAPqYOJ+I7lE1JD0Im59iec
	Egy+37nZUH1Tb7W4Txr4SoVL5fNKQIy0g4cxVgEkUFuxxOqkePrMZ42l8iswHzdnYuzF+C
X-Received: by 2002:a05:600c:19c8:b0:4bb:eed1:4c49 with SMTP id 5b1f17b1804b1-4bc0ed24c7dmr52171665e9.15.1796819910448;
        Wed, 09 Dec 2026 04:38:30 -0800 (PST)
Received: from satan.local (ppp-2-86-128-127.home.otenet.gr. [2.86.128.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d3ee9dsm36588925e9.2.2026.12.09.04.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:38:30 -0800 (PST)
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Date: Wed, 09 Dec 2026 14:38:25 +0200
Subject: [PATCH RFC] Add 802.11 Device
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
Message-Id: <20261209-virtio-wifi-v1-1-fdfdfe626f6d@linaro.org>
References: <20261209-virtio-wifi-v1-0-fdfdfe626f6d@linaro.org>
In-Reply-To: <20261209-virtio-wifi-v1-0-fdfdfe626f6d@linaro.org>
To: virtio-comment@lists.linux.dev
Cc: =?utf-8?q?Mitsuya_Ikuya_=28=E4=B8=89=E3=83=84=E5=B1=8B_=E9=83=81=E5=93=89=29?= <mitsuya.ikuya@jp.panasonic.com>, 
 =?utf-8?q?KUZU_KAZUKI_=28=E8=91=9B=E7=94=9F_=E4=B8=80=E6=A8=B9=29?= <kuzu.kazuki@jp.panasonic.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Johannes Berg <johannes@sipsolutions.net>, linux-wireless@vger.kernel.org, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=61658;
 i=manos.pitsidianakis@linaro.org; h=from:subject:message-id;
 bh=3943hJG6bzLSmW+atnLVclrVimoNyFqoLA/sJzocFuQ=;
 b=owEBiQJ2/ZANAwAKAXcpx3B/fgnQAcsmYgBrGUvEypqRah9UVLhrx/5HlQGx903VA3D5JNOY5
 DwXez5lUF+JAk8EAAEKADkWIQTMXBtORKBW84dwHRB3Kcdwf34J0AUCaxlLxBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQdynHcH9+CdDrEQ/+JEyf/ksLMp/bt2iziJO51SkuRLP88ed
 7fFIYj0K3GA6yxxPJ0ta8JMD2WXkAhqm5Dk34CURat3WFmBQGcNpjITlcwgBnP0ikUYoCMXLsPm
 qXx6lW5kHbXx+6R/1dmCZaBGvf5ahg4fzQXh9LBuoZMtQkmiyKpcGmwdmQycivFyG8uGwxUQLun
 lvZr6Q/deh1YtSpAByet6Ljawm7rpJnAKZwovk9X6aUPJ1zjsBDvPxDCA1xdtE+y16jc6HZAVz/
 4uMEUqqmGey1FfFfAiLrHwl2JNbVVsACZZJR1xw71t7Yg4kwvAhiZmKJ2Pef+5yr/m7udkFmXNb
 fcfOzNTTdrBNFexDMLRTV1jWoL7T7gVJUVR4Y2jN88hqqpzyuFfs51hWLp4u13JekCH1CJXiWSA
 KmS4a+eOiJYOKerRMdm8mrLhh+lnCjpMcePAFRbPEURCpxU0W3WBdpe66dyf5+QlAz7S/IaEDM3
 schtzbaDsOLxs0DlIG7tdkZt58K0iI8u/4gXS/GZKpzWoKbZdC1COPTGS/aFRbrln1Fg3OrrVpI
 s8En+/kehzHFHBjRqavoTDsUXrhy7GptNm73QA8HnwU/Ksv/lA7gOfbBA8JubgzePJGxMeSI7uE
 xiIHq33cMoaNiqHhaYDd+KOvvqfRKfzHxyii4BxZ0DUOFqwPlL8s=
X-Developer-Key: i=manos.pitsidianakis@linaro.org; a=openpgp;
 fpr=7C721DF9DB3CC7182311C0BF68BC211D47B421E1

Add specification for a new 802.11 device, with device ID == 10.

Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
---
 conformance.tex                          |    4 +
 content.tex                              |    3 +-
 device-types/wifi/description.tex        | 1283 ++++++++++++++++++++++++++++++
 device-types/wifi/device-conformance.tex |   15 +
 device-types/wifi/driver-conformance.tex |   10 +
 introduction.tex                         |    5 +
 6 files changed, 1319 insertions(+), 1 deletion(-)

diff --git a/conformance.tex b/conformance.tex
index 9af31e2..cd5f09a 100644
--- a/conformance.tex
+++ b/conformance.tex
@@ -39,6 +39,7 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
 \ref{sec:Conformance / Driver Conformance / SPI Controller Driver Conformance},
 \ref{sec:Conformance / Driver Conformance / Media Driver Conformance} or
 \ref{sec:Conformance / Driver Conformance / RTC Driver Conformance}.
+\ref{sec:Conformance / Driver Conformance / 802.11 Driver Conformance}.
 
     \item Clause \ref{sec:Conformance / Legacy Interface: Transitional Device and Transitional Driver Conformance}.
   \end{itemize}
@@ -70,6 +71,7 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
 \ref{sec:Conformance / Device Conformance / SPI Controller Device Conformance},
 \ref{sec:Conformance / Device Conformance / Media Device Conformance} or
 \ref{sec:Conformance / Device Conformance / RTC Device Conformance}.
+\ref{sec:Conformance / Driver Conformance / 802.11 Device Conformance}.
 
     \item Clause \ref{sec:Conformance / Legacy Interface: Transitional Device and Transitional Driver Conformance}.
   \end{itemize}
@@ -170,6 +172,7 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
 \input{device-types/spi/driver-conformance.tex}
 \input{device-types/media/driver-conformance.tex}
 \input{device-types/rtc/driver-conformance.tex}
+\input{device-types/wifi/driver-conformance.tex}
 
 \conformance{\section}{Device Conformance}\label{sec:Conformance / Device Conformance}
 
@@ -264,6 +267,7 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
 \input{device-types/spi/device-conformance.tex}
 \input{device-types/media/device-conformance.tex}
 \input{device-types/rtc/device-conformance.tex}
+\input{device-types/wifi/device-conformance.tex}
 
 \conformance{\section}{Legacy Interface: Transitional Device and Transitional Driver Conformance}\label{sec:Conformance / Legacy Interface: Transitional Device and Transitional Driver Conformance}
 A conformant implementation MUST be either transitional or
diff --git a/content.tex b/content.tex
index 243ce2d..3e3b86c 100644
--- a/content.tex
+++ b/content.tex
@@ -729,7 +729,7 @@ \chapter{Device Types}\label{sec:Device Types}
 \hline
 9          &   9P transport     \\
 \hline
-10         &   mac80211 wlan    \\
+10         &   802.11 device   \\
 \hline
 11         &   rproc serial     \\
 \hline
@@ -837,6 +837,7 @@ \chapter{Device Types}\label{sec:Device Types}
 \input{device-types/spi/description.tex}
 \input{device-types/media/description.tex}
 \input{device-types/rtc/description.tex}
+\input{device-types/wifi/description.tex}
 
 \chapter{Reserved Feature Bits}\label{sec:Reserved Feature Bits}
 
diff --git a/device-types/wifi/description.tex b/device-types/wifi/description.tex
new file mode 100644
index 0000000..ebb2462
--- /dev/null
+++ b/device-types/wifi/description.tex
@@ -0,0 +1,1283 @@
+\section{802.11 Device}\label{sec:Device Types / 802.11 Device}
+
+The 802.11 device supports the transmission and reception of \hyperref[intro:IEEE 802.11]{802.11} frames.
+It includes additional functionality to support Station, AP Mode workflows such as authentication.
+
+\subsection{Device ID}\label{sec:Device Types / 802.11 Device / Device ID}
+
+10
+
+\subsection{Virtqueues}\label{sec:Device Types / 802.11 Device / Virtqueues}
+
+\begin{description}
+\item[0] controlq
+\item[1] eventq
+\item[2] txq
+\item[3] rxq
+\end{description}
+
+The driver enqueues control requests to the controlq to change or query configuration.
+
+The device enqueues asynchronous events (such as scan results) to the eventq.
+
+\subsection{Feature bits}\label{sec:Device Types / 802.11 Device / Feature bits}
+
+\begin{description}
+  \item[VIRTIO_WIFI_F_AUTHENTICATE (0)] Device supports authentication commands \hyperref[sec:Device Types / 802.11 Device / Device Operation / Common Definitions / Authentication Types]{VIRTIO_WIFI_CMD_AUTHENTICATE} and \hyperref[sec:Device Types / 802.11 Device / Device Operation / Common Definitions / Authentication Types]{VIRTIO_WIFI_CMD_DEAUTHENTICATE}.
+\item[VIRTIO_WIFI_F_CONNECT (1)] Device supports connection command \hyperref[def:Device Types / 802.11 Device / Device Operation / Connection / VIRTIO_WIFI_CMD_CONNECT]{VIRTIO_WIFI_CMD_CONNECT}.
+\item[VIRTIO_WIFI_F_CHANGE_INTERFACE (2)] Device supports \hyperref[sec:Device Types / 802.11 Device / Device Operation / Interface Management / Modifying Interfaces]{VIRTIO_WIFI_CMD_CHANGE_INTERFACE}.
+\item[VIRTIO_WIFI_F_START_AP (3)] Device supports \hyperref[sec:Device Types / 802.11 Device / Device Operation / Access Point Management / Starting an Access Point]{VIRTIO_WIFI_CMD_START_AP} and \hyperref[sec:Device Types / 802.11 Device / Device Operation / Access Point Management / Starting an Access Point]{VIRTIO_WIFI_CMD_STOP_AP}.
+\item[VIRTIO_WIFI_F_REGISTER_FRAME (4)] Device supports \hyperref[sec:Device Types / 802.11 Device / Device Operation / Registering Reception of Specific 802.11 Frames]{VIRTIO_WIFI_CMD_REGISTER_FRAME}.
+\end{description}
+
+\subsection{Device configuration layout}\label{sec:Device Types / 802.11 Device / Device configuration layout}
+
+All of the device configuration fields are read-only for the driver.
+
+\begin{lstlisting}
+struct virtio_wifi_config {
+	le32 num_of_ifaces;
+# define VIRTIO_WIFI_FLAG_AP_SME (1 << 0)
+	le32 flags;
+	le32 iftypes;
+	le32 available_antennas_tx;
+	le32 available_antennas_rx;
+	le32 n_cipher_suites;
+} __attribute__((packed));
+\end{lstlisting}
+
+\begin{description}
+\item[\field{num_of_ifaces}] number of existing interfaces
+\item[\field{flags}] flags
+\item[\field{iftypes}] supported interface types (bitmask of \hyperref[def:Device Types / 802.11 Device / Device Operation / Common Definitions / Interface Types / enum virtio_wifi_iftype]{\field{enum virtio_wifi_iftype}})
+\item[\field{available_antennas_tx}] available transmission antennas
+\item[\field{available_antennas_rx}] available reception antennas
+\item[\field{n_cipher_suites}] total number of cipher suits
+\end{description}
+
+\subsection{Device Initialization}\label{sec:Device Types / 802.11 Device / Device Initialization}
+
+The driver populates rxq and eventq with appropriately large buffers.
+
+The driver determines the number of existing interfaces, and queries them with \hyperref[sec:Device Types / 802.11 Device / Device Operation / Interface Management / Querying Interfaces]{VIRTIO_WIFI_CMD_GET_INTERFACES}.
+
+\subsection{Device Operation}\label{sec:Device Types / 802.11 Device / Device Operation}
+
+The driver makes a request available in the controlq. The device fills
+in the response and uses the buffer. The controlq uses common request
+and response headers.
+
+The device can send asynchronous events to the driver via the eventq.
+
+The driver can transmit packets by placing them in the txq.
+
+The device places received packets in the rxq.
+
+For the control, rx and tx queues a common header is defined for requests and responses:
+
+\begin{lstlisting}
+/* common request and response header */
+struct virtio_wifi_hdr {
+	le32 code;
+	le32 index;
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{code}] identifies the command type or response status.
+\item[\field{index}] indicates what interface (or other resource) index a
+command refers to.
+\end{description}
+
+In a response, if \field{code} is not VIRTIO_WIFI_S_OK, the value of other response
+data is undefined.
+
+The following commands are defined for the controlq:
+
+\begin{lstlisting}
+enum {
+	VIRTIO_WIFI_CMD_INVALID = 0,
+	VIRTIO_WIFI_CMD_GET_INTERFACES,
+	VIRTIO_WIFI_CMD_NEW_INTERFACE,
+	VIRTIO_WIFI_CMD_CHANGE_INTERFACE,
+	VIRTIO_WIFI_CMD_DELETE_INTERFACE,
+	VIRTIO_WIFI_CMD_GET_BAND,
+	VIRTIO_WIFI_CMD_GET_BAND_CHANNEL,
+	VIRTIO_WIFI_CMD_GET_BAND_BITRATE,
+	VIRTIO_WIFI_CMD_GET_CIPHERSUITES,
+	VIRTIO_WIFI_CMD_TRIGGER_SCAN,
+	VIRTIO_WIFI_CMD_CONNECT,
+	VIRTIO_WIFI_CMD_AUTHENTICATE,
+	VIRTIO_WIFI_CMD_ASSOCIATE,
+	VIRTIO_WIFI_CMD_DEAUTHENTICATE,
+	VIRTIO_WIFI_CMD_DISASSOCIATE,
+	VIRTIO_WIFI_CMD_ADD_KEY,
+	VIRTIO_WIFI_CMD_SET_KEY,
+	VIRTIO_WIFI_CMD_GET_KEY,
+	VIRTIO_WIFI_CMD_DEL_KEY,
+	VIRTIO_WIFI_CMD_SET_STATION,
+	VIRTIO_WIFI_CMD_IF_OPERSTATE,
+	VIRTIO_WIFI_CMD_GET_SURVEY,
+	VIRTIO_WIFI_CMD_START_AP,
+	VIRTIO_WIFI_CMD_STOP_AP,
+	VIRTIO_WIFI_CMD_REGISTER_FRAME,
+
+	/* common status codes */
+	VIRTIO_WIFI_S_OK = 0x8000,
+	VIRTIO_WIFI_S_BAD_MSG,
+	VIRTIO_WIFI_S_NOT_SUPP,
+	VIRTIO_WIFI_S_IO_ERR,
+	VIRTIO_WIFI_S_NET_DOWN,
+	VIRTIO_WIFI_S_NOT_CONN,
+	VIRTIO_WIFI_S_NO_LINK
+};
+\end{lstlisting}
+
+The following commands are defined for the txq and rxq:
+
+\begin{lstlisting}
+/* rxq/txq commands */
+enum {
+	VIRTIO_WIFI_802_3,
+	VIRTIO_WIFI_802_11,
+};
+\end{lstlisting}
+
+\drivernormative{\subsubsection}{Device Operation}{Device Types / 802.11 Device / Device Operation}
+
+The driver MUST interpret response fields other than the \field{struct
+virtio_wifi_hdr} field \field{code} only when \field{code} is
+VIRTIO_WIFI_S_OK.
+
+The driver MUST allocate enough space for the response in a
+device-writable controlq buffer.
+
+The driver MUST populate rxq and eventq with buffers.
+
+The driver MUST allocate enough space for responses in a device-writable rxq and eventq buffer.
+
+The driver MUST set any \emph{reserved} and \emph{padding} fields in a driver-writable buffer
+to zero.
+
+\devicenormative{\subsubsection}{Device Operation}{Device Types / 802.11 Device / Device Operation}
+
+For \field{struct virtio_wifi_hdr}, the device MUST set the
+\field{code} field to VIRTIO_WIFI_S_OK if the device successfully
+executed the request.
+
+For \field{struct virtio_wifi_hdr}, the device MUST set the
+\field{code} field to a status other than VIRTIO_WIFI_S_OK if the
+device did not successfully execute the request.
+
+For \field{struct virtio_wifi_hdr}, the device MUST set the
+\field{code} field to VIRTIO_WIFI_S_NOT_SUPP if the device could not
+execute the specific request due to an implementation limitation.
+
+For \field{struct virtio_wifi_hdr}, the device MUST set the
+\field{code} field to VIRTIO_WIFI_S_NOT_SUPP for a request with a
+value of the request \field{code} field which depends on a feature bit that has not been negotiated.
+
+For \field{struct virtio_wifi_hdr}, the device MUST set the
+\field{code} field to VIRTIO_WIFI_S_NOT_SUPP for a request with a
+value of the request \field{code} field which is not described in this
+specification.
+
+For \field{struct virtio_wifi_hdr}, the device MUST set the
+\field{code} field to VIRTIO_WIFI_S_BAD_MSG if the \field{index}
+field value supplied with the request does not identify an interface or other resource.
+
+For \field{struct virtio_wifi_hdr}, the device MUST set the \field{code} field
+to VIRTIO_WIFI_S_BAD_MSG if the response does not fit into device's write-only
+buffer.
+
+For \field{struct virtio_wifi_hdr}, the device MUST NOT set the
+\field{code} field if the \field{code} field does not fit into the
+device write-only buffer.
+
+If the device read-only buffer is bigger than the size of the request
+specified in the request header, the device MUST ignore the additional
+space.
+
+If the device write-only buffer is bigger than the size of the response
+corresponding to the request header, the device MUST ignore the
+additional space.
+
+The device MUST set \emph{reserved} and \emph{padding} fields in a device-writable buffer
+to zero.
+
+The device MUST NOT set bits in \emph{flags} fields in a device-writable
+buffer which are not allowed according to the negotiated features.
+
+\subsubsection{Common Definitions}\label{sec:Device Types / 802.11 Device / Device Operation / Common Definitions}
+
+This section makes common definitions.
+
+\paragraph{Type-Length-Value Header}\label{sec:Device Types / 802.11 Device / Device Operation / Common Definitions / Type-Length-Value Header}
+
+Many requests and responses carry data fields of variable size.
+
+These data fields are placed in the queue directly after the request or response structure.
+
+Each data field consists of a Type-Length header followed by the content of the field.
+
+\begin{lstlisting}
+/* common type-length-value header */
+struct virtio_wifi_tlv {
+	le32 type;
+	le32 length;
+	le32 value[];
+};
+\end{lstlisting}
+
+\paragraph{Authentication Types}\label{sec:Device Types / 802.11 Device / Device Operation / Common Definitions / Authentication Types}
+
+\label{def:Device Types / 802.11 Device / Device Operation / Common Definitions / Interface Types / enum virtio_wifi_auth_type}
+\begin{lstlisting}
+enum virtio_wifi_auth_type {
+	VIRTIO_WIFI_AUTHTYPE_OPEN_SYSTEM = 0,
+	VIRTIO_WIFI_AUTHTYPE_SHARED_KEY,
+	VIRTIO_WIFI_AUTHTYPE_FT,
+	VIRTIO_WIFI_AUTHTYPE_NETWORK_EAP,
+	VIRTIO_WIFI_AUTHTYPE_SAE,
+	VIRTIO_WIFI_AUTHTYPE_FILS_SK,
+	VIRTIO_WIFI_AUTHTYPE_FILS_SK_PFS,
+	VIRTIO_WIFI_AUTHTYPE_FILS_PK,
+	VIRTIO_WIFI_AUTHTYPE_EPPKE,
+};
+\end{lstlisting}
+
+\paragraph{Interface Types}\label{sec:Device Types / 802.11 Device / Device Operation / Common Definitions / Interface Types}
+
+\label{def:Device Types / 802.11 Device / Device Operation / Common Definitions / Interface Types / enum virtio_wifi_iftype}The following interface types are defined:
+
+\begin{lstlisting}
+enum virtio_wifi_iftype {
+	VIRTIO_WIFI_IFTYPE_UNSPECIFIED = 0,
+	VIRTIO_WIFI_IFTYPE_ADHOC,
+	VIRTIO_WIFI_IFTYPE_STATION,
+	VIRTIO_WIFI_IFTYPE_AP,
+	VIRTIO_WIFI_IFTYPE_AP_VLAN,
+	VIRTIO_WIFI_IFTYPE_WDS,
+	VIRTIO_WIFI_IFTYPE_MONITOR,
+	VIRTIO_WIFI_IFTYPE_MESH_POINT,
+	VIRTIO_WIFI_IFTYPE_P2P_CLIENT,
+	VIRTIO_WIFI_IFTYPE_P2P_GO,
+	VIRTIO_WIFI_IFTYPE_P2P_DEVICE,
+	VIRTIO_WIFI_IFTYPE_OCB,
+	VIRTIO_WIFI_IFTYPE_NAN,
+	VIRTIO_WIFI_IFTYPE_MAX,
+};
+\end{lstlisting}
+
+The following definition dictates the address byte length:
+
+\begin{lstlisting}
+#define ETH_ALEN 6 /* Octets in one ethernet addr	 */
+\end{lstlisting}
+
+The following definition dictates the maximum allowed SSID length:
+
+\begin{lstlisting}
+#define IEEE80211_MAX_SSID_LEN 32
+\end{lstlisting}
+
+The following definitions dictate the maximum allowed cipher suites and authentication and key management (AKM) suites:
+
+\begin{lstlisting}
+#define MAX_NR_CIPHER_SUITES 5
+#define MAX_NUM_AKM_SUITES 10
+\end{lstlisting}
+
+\label{def:Device Types / 802.11 Device / Device Operation / Common Definitions / Interface Types / WPA versions}The following definitions dictate WPA versions:
+
+\begin{lstlisting}
+#define WPA_VERSION_1 (1 << 0)
+#define WPA_VERSION_2 (2 << 0)
+#define WPA_VERSION_3 (3 << 0)
+\end{lstlisting}
+
+\paragraph{Deauthentication And Disassociation types}\label{sec:Device Types / 802.11 Device / Device Operation / Common Definitions / Deauthentication And Disassociation types}
+
+\begin{lstlisting}
+/* Used both for deauthentication and disassociation */
+struct virtio_wifi_disconnect_request {
+	struct virtio_wifi_hdr hdr;
+	u8 mac[ETH_ALEN];
+	le16 reason_code;
+	u8 local_state_change;
+	u8 padding[7];
+};
+
+enum virtio_wifi_disconnect_request_field {
+	VIRTIO_WIFI_DISCONN_REQ_IE = 0,
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{mac}] The MAC address to disconnect from.
+\item[\field{reason_code}] 802.11 reason code as defined in \hyperref[intro:IEEE 802.11]{802.11 spec}.
+\item[\field{local_state_change}] if set, change local state only and do not set a Deauthentication frame.
+\item[\field{VIRTIO_WIFI_DISCONN_REQ_IE}] contains a request Information Element (IE) and is optional.
+\end{description}
+
+\subsubsection{Events}\label{sec:sec:Device Types / 802.11 Device / Device Operation / Events}
+
+\begin{lstlisting}
+enum virtio_wifi_event_code {
+	VIRTIO_WIFI_EVENT_CODE_INVALID = 0,
+	VIRTIO_WIFI_EVENT_CODE_SCAN_RESULT,
+	VIRTIO_WIFI_EVENT_CODE_END_SCAN,
+	VIRTIO_WIFI_EVENT_CODE_CANCEL_SCAN,
+	VIRTIO_WIFI_EVENT_CODE_AUTHENTICATE,
+	VIRTIO_WIFI_EVENT_CODE_AUTHENTICATE_TIMED_OUT,
+	VIRTIO_WIFI_EVENT_CODE_ASSOCIATE,
+	VIRTIO_WIFI_EVENT_CODE_ASSOCIATE_TIMED_OUT,
+	VIRTIO_WIFI_EVENT_CODE_CONNECT,
+	VIRTIO_WIFI_EVENT_CODE_CONNECT_TIMED_OUT,
+	VIRTIO_WIFI_EVENT_CODE_DISCONNECT,
+	VIRTIO_WIFI_EVENT_CODE_DISASSOCIATE,
+	VIRTIO_WIFI_EVENT_CODE_DEAUTHENTICATE,
+	VIRTIO_WIFI_EVENT_CODE_NEW_STATION,
+	VIRTIO_WIFI_EVENT_CODE_DELETE_STATION,
+};
+
+struct virtio_wifi_event {
+	le32 code;
+	le32 ifindex;
+};
+\end{lstlisting}
+
+Each \field{struct virtio_wifi_event} might be embedded in another structure, depending on the event code type.
+
+\subsubsection{Querying Physical Properties}\label{sec:Device Types / 802.11 Device / Device Operation / Querying Physical Properties}
+
+The driver can query static physical properties of the device using the
+commands \hyperref[sec:Device Types / 802.11 Device / Device Operation / Querying Physical Properties / Frequency Bands]{VIRTIO_WIFI_CMD_GET_BAND}, \hyperref[sec:Device Types / 802.11 Device / Device Operation / Querying Physical Properties / Channels]{VIRTIO_WIFI_CMD_GET_BAND_CHANNEL},
+\hyperref[sec:Device Types / 802.11 Device / Device Operation / Querying Physical Properties / Bitrates]{VIRTIO_WIFI_CMD_GET_BAND_BITRATE} and \hyperref[sec:Device Types / 802.11 Device / Device Operation / Querying Physical Properties / Cipher Suites]{VIRTIO_WIFI_CMD_GET_CIPHERSUITES}.
+
+\devicenormative{\paragraph}{Device Operation}{Device Types / 802.11 Device / Device Operation / Querying Physical Properties}
+
+The device MUST return always the same results for commands
+\hyperref[sec:Device Types / 802.11 Device / Device Operation / Querying Physical Properties / Frequency Bands]{VIRTIO_WIFI_CMD_GET_BAND}, \hyperref[sec:Device Types / 802.11 Device / Device Operation / Querying Physical Properties / Channels]{VIRTIO_WIFI_CMD_GET_BAND_CHANNEL},
+\hyperref[sec:Device Types / 802.11 Device / Device Operation / Querying Physical Properties / Bitrates]{VIRTIO_WIFI_CMD_GET_BAND_BITRATE}, \hyperref[sec:Device Types / 802.11 Device / Device Operation / Querying Physical Properties / Cipher Suites]{VIRTIO_WIFI_CMD_GET_CIPHERSUITES} from the
+moment it gets initialized until it gets reset.
+
+\paragraph{Frequency Bands}\label{sec:Device Types / 802.11 Device / Device Operation / Querying Physical Properties / Frequency Bands}
+
+The command VIRTIO_WIFI_CMD_GET_BAND requests information about a specific frequency band.
+
+The field \field{index} in the request's \field{struct virtio_wifi_hdr} contains the band kind value of type \field{enum virtio_wifi_freq_band}.
+
+\begin{lstlisting}
+/**
+ * enum virtio_wifi_freq_band - Frequency band
+ * @VIRTIO_WIFI_BAND_2GHZ: 2.4 GHz ISM band
+ * @VIRTIO_WIFI_BAND_5GHZ: around 5 GHz band (4.9 - 5.7 GHz)
+ * @VIRTIO_WIFI_BAND_60GHZ: around 60 GHz band (58.32 - 69.12 GHz)
+ * @VIRTIO_WIFI_BAND_6GHZ: around 6 GHz band (5.9 - 7.2 GHz)
+ * @VIRTIO_WIFI_BAND_S1GHZ: around 900MHz, supported by S1G PHYs
+ * @VIRTIO_WIFI_BAND_LC: light communication band
+ */
+enum virtio_wifi_freq_band {
+	VIRTIO_WIFI_FREQ_BAND_2GHZ = 0,
+	VIRTIO_WIFI_FREQ_BAND_5GHZ,
+	VIRTIO_WIFI_FREQ_BAND_60GHZ,
+	VIRTIO_WIFI_FREQ_BAND_6GHZ,
+	VIRTIO_WIFI_FREQ_BAND_S1GHZ,
+	VIRTIO_WIFI_FREQ_BAND_LC,
+};
+
+/* enum ieee80211_edmg_bw_config */
+enum virtio_wifi_edmg_bw_config {
+	VIRTIO_WIFI_EDMG_BW_CONFIG_INVALID = 0,
+	VIRTIO_WIFI_EDMG_BW_CONFIG_4 = 4,
+	VIRTIO_WIFI_EDMG_BW_CONFIG_5 = 5,
+	VIRTIO_WIFI_EDMG_BW_CONFIG_6 = 6,
+	VIRTIO_WIFI_EDMG_BW_CONFIG_7 = 7,
+	VIRTIO_WIFI_EDMG_BW_CONFIG_8 = 8,
+	VIRTIO_WIFI_EDMG_BW_CONFIG_9 = 9,
+	VIRTIO_WIFI_EDMG_BW_CONFIG_10 = 10,
+	VIRTIO_WIFI_EDMG_BW_CONFIG_11 = 11,
+	VIRTIO_WIFI_EDMG_BW_CONFIG_12 = 12,
+	VIRTIO_WIFI_EDMG_BW_CONFIG_13 = 13,
+	VIRTIO_WIFI_EDMG_BW_CONFIG_14 = 14,
+	VIRTIO_WIFI_EDMG_BW_CONFIG_15 = 15,
+};
+
+struct virtio_wifi_band {
+  struct virtio_wifi_hdr hdr;
+  /* enum virtio_wifi_freq_band */
+  le32 band;
+  le32 n_channels;
+  le32 n_bitrates;
+  le16 n_iftype_data;
+  struct virtio_wifi_sta_ht_cap {
+    le16 cap; /* use IEEE80211_HT_CAP_ */
+    u8 ht_supported;
+    u8 ampdu_factor;
+    u8 ampdu_density;
+    u8 padding;
+    struct mcs_info {
+      le16 rx_highest;
+      #define VIRTIO_WIFI_HT_MCS_MASK_LEN 10
+      u8 rx_mask[VIRTIO_WIFI_HT_MCS_MASK_LEN];
+      u8 tx_params;
+      u8 reserved;
+    } mcs;
+  } ht_cap;
+  le16 padding;
+  struct sta_vht_cap {
+    le32 vht_supported;
+    le32 cap; /* use IEEE80211_VHT_CAP_ */
+    struct virtio_wifi_vht_mcs_info {
+      le16 rx_mcs_map;
+      le16 rx_highest;
+      le16 tx_mcs_map;
+      le16 tx_highest;
+    } vht_mcs;
+  } vht_cap;
+  /* struct ieee80211_sta_s1g_cap */
+  struct sta_s1g_cap {
+    u8 s1g;
+    u8 cap[10]; /* use S1G_CAPAB_ */
+    u8 nss_mcs[5];
+  } s1g_cap;
+  /* struct ieee80211_edmg */
+  struct virtio_wifi_edmg {
+    u8 channels;
+    u8 padding[3];
+    /* enum virtio_wifi_edmg_bw_config */
+    le32 bw_config;
+  } edmg_cap;
+  };
+\end{lstlisting}
+
+\begin{description}
+\item[\field{band}] The frequency band value.
+\item[\field{n_channels}] The number of channels in the band, which can then be requested with \hyperref[sec:Device Types / 802.11 Device / Device Operation / Querying Physical Properties / Channels]{VIRTIO_WIFI_CMD_GET_BAND_CHANNEL}.
+\item[\field{n_bitrates}] The number of bitrates in the band, which can then be requested with \hyperref[sec:Device Types / 802.11 Device / Device Operation / Querying Physical Properties / Bitrates]{VIRTIO_WIFI_CMD_GET_BAND_BITRATE}.
+\item[\field{n_iftype_data}] placeholder
+\end{description}
+
+\field{struct virtio_wifi_sta_ht_cap} fields:
+
+\begin{description}
+  \item[\field{cap}] % TODO /* use IEEE80211_HT_CAP_ */
+  \item[\field{ht_supported}] % TODO
+  \item[\field{ampdu_factor}] % TODO
+  \item[\field{ampdu_density}] % TODO
+\end{description}
+
+\field{struct mcs_info} fields:
+
+\begin{description}
+\item[\field{rx_highest}] % TODO
+\item[\field{rx_mask[VIRTIO_WIFI_HT_MCS_MASK_LEN]}] % TODO
+\item[\field{tx_params}] % TODO
+\end{description}
+
+\field{struct sta_vht_cap} fields:
+
+\begin{description}
+  \item[\field{vht_supported}] % TODO
+  \item[\field{cap}] % TODO /* use IEEE80211_VHT_CAP_ */
+\end{description}
+
+\field{struct virtio_wifi_vht_mcs_info} fields:
+
+\begin{description}
+    \item[\field{rx_mcs_map}] % TODO
+    \item[\field{rx_highest}] % TODO
+    \item[\field{tx_mcs_map}] % TODO
+    \item[\field{tx_highest}] % TODO
+\end{description}
+
+\field{struct sta_s1g_cap} fields:
+
+\begin{description}
+  \item[\field{s1g}] % TODO
+  \item[\field{cap[10]}] % TODO /* use S1G_CAPAB_ */
+  \item[\field{nss_mcs[5]}] % TODO
+\end{description}
+
+\field{struct ieee80211_edmg} fields:
+
+\begin{description}
+  \item[\field{channels}] % TODO
+  \item[\field{bw_config}] % TODO /* enum virtio_wifi_edmg_bw_config */
+\end{description}
+
+\paragraph{Channels}\label{sec:Device Types / 802.11 Device / Device Operation / Querying Physical Properties / Channels}
+
+The command VIRTIO_WIFI_CMD_GET_BAND_CHANNEL requests information about a specific frequency channel.
+
+The field \field{index} in the request's \field{struct virtio_wifi_hdr} contains the band kind value of type \field{enum virtio_wifi_freq_band}.
+
+The field \field{channel_index} in the request's \field{struct virtio_wifi_cmd_get_band_channel_request} contains the channel index.
+
+\begin{lstlisting}
+struct virtio_wifi_cmd_get_band_channel_request {
+	/* VIRTIO_WIFI_CMD_GET_BAND_CHANNEL */
+	struct virtio_wifi_hdr hdr;
+	le32 channel_index;
+};
+\end{lstlisting}
+
+\begin{lstlisting}
+enum virtio_wifi_chan_width {
+	VIRTIO_WIFI_CHAN_WIDTH_20_NOHT = 0,
+	VIRTIO_WIFI_CHAN_WIDTH_20,
+	VIRTIO_WIFI_CHAN_WIDTH_40,
+	VIRTIO_WIFI_CHAN_WIDTH_80,
+	VIRTIO_WIFI_CHAN_WIDTH_80P80,
+	VIRTIO_WIFI_CHAN_WIDTH_160,
+	VIRTIO_WIFI_CHAN_WIDTH_5,
+	VIRTIO_WIFI_CHAN_WIDTH_10,
+	VIRTIO_WIFI_CHAN_WIDTH_1,
+	VIRTIO_WIFI_CHAN_WIDTH_2,
+	VIRTIO_WIFI_CHAN_WIDTH_4,
+	VIRTIO_WIFI_CHAN_WIDTH_8,
+	VIRTIO_WIFI_CHAN_WIDTH_16,
+	VIRTIO_WIFI_CHAN_WIDTH_320,
+};
+
+struct virtio_wifi_channel {
+	struct virtio_wifi_hdr hdr;
+	/* enum virtio_wifi_freq_band */
+	le32 band;
+	le32 center_freq;
+	le32 center_freq1;
+	le32 center_freq2;
+	le16 freq_offset;
+	le16 hw_value;
+	/* enum virtio_wifi_chan_width */
+	le32 width;
+	le32 flags;
+	le32 max_antenna_gain;
+	le32 max_power;
+	le32 max_reg_power;
+	le32 dfs_state_entered;
+	le32 dfs_cac_ms;
+	u8 beacon_found;
+	u8 psd;
+	le16 reserved;
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{band}] The frequency band value.
+\item[\field{center_freq}] The BSS frequency.
+\item[\field{center_freq1}] Center frequency of the first part of the channel, used for anything but 20 MHz bandwidth.
+\item[\field{center_freq2}] Center frequency of the second part of the channel, used only for 80+80 MHz bandwidth.
+\item[\field{freq_offset}] The BSS frequency offset.
+\item[\field{hw_value}] Hardware-specific value for the channel
+\item[\field{width}] channel width information of type \field{enum virtio_wifi_chan_width}
+\item[\field{flags}] % TODO
+\item[\field{max_antenna_gain}] % TODO
+\item[\field{max_power}] % TODO
+\item[\field{max_reg_power}] % TODO
+\item[\field{dfs_state_entered}] % TODO
+\item[\field{dfs_cac_ms}] % TODO
+\item[\field{beacon_found}] % TODO
+\item[\field{psd}] % TODO
+\end{description}
+
+\paragraph{Bitrates}\label{sec:Device Types / 802.11 Device / Device Operation / Querying Physical Properties / Bitrates}
+
+The command VIRTIO_WIFI_CMD_GET_BAND_BITRATE requests information about a specific frequency bitrate.
+
+The field \field{index} in the request's \field{struct virtio_wifi_hdr} contains the band kind value of type \field{enum virtio_wifi_freq_band}.
+
+The field \field{bitrate_index} in the request's \field{struct virtio_wifi_cmd_get_band_bitrate_request} contains the bitrate index.
+
+\begin{lstlisting}
+struct virtio_wifi_cmd_get_band_bitrate_request {
+	/* VIRTIO_WIFI_CMD_GET_BAND_BITRATE */
+	struct virtio_wifi_hdr hdr;
+	le32 band_index;
+};
+\end{lstlisting}
+
+On success, the response is:
+
+\begin{lstlisting}
+struct virtio_wifi_band_bitrate {
+	struct virtio_wifi_hdr hdr;
+	le32 flags;
+	le16 bitrate;
+	le16 hw_value;
+	le16 hw_value_short;
+	le16 reserved;
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{flags}] % TODO
+\item[\field{bitrate}] % TODO
+\item[\field{hw_value}] Hardware-specific value for the bitrate
+\item[\field{hw_value_short}] % TODO
+\end{description}
+
+\paragraph{Cipher Suites}\label{sec:Device Types / 802.11 Device / Device Operation / Querying Physical Properties / Cipher Suites}
+
+The command VIRTIO_WIFI_CMD_GET_CIPHERSUITES requests the supported cipher suites.
+
+The driver can discover the total number of cipher suits from the configuration
+space's \field{n_cipher_suites} in order to allocate a large enough buffer for
+the response in the device-writable area.
+
+The device returns an array of little-endian 32-bit encoded cipher suits.
+
+The encoding is as follows:
+
+\begin{lstlisting}
+/* source: include/linux/ieee80211.h */
+#define SUITE(oui, id)	(((oui) << 8) | (id))
+
+/* cipher suite selectors */
+#define WLAN_CIPHER_SUITE_USE_GROUP	SUITE(0x000FAC, 0)
+#define WLAN_CIPHER_SUITE_WEP40		SUITE(0x000FAC, 1)
+#define WLAN_CIPHER_SUITE_TKIP		SUITE(0x000FAC, 2)
+/* reserved: 				SUITE(0x000FAC, 3) */
+#define WLAN_CIPHER_SUITE_CCMP		SUITE(0x000FAC, 4)
+#define WLAN_CIPHER_SUITE_WEP104	SUITE(0x000FAC, 5)
+#define WLAN_CIPHER_SUITE_AES_CMAC	SUITE(0x000FAC, 6)
+#define WLAN_CIPHER_SUITE_GCMP		SUITE(0x000FAC, 8)
+#define WLAN_CIPHER_SUITE_GCMP_256	SUITE(0x000FAC, 9)
+#define WLAN_CIPHER_SUITE_CCMP_256	SUITE(0x000FAC, 10)
+#define WLAN_CIPHER_SUITE_BIP_GMAC_128	SUITE(0x000FAC, 11)
+#define WLAN_CIPHER_SUITE_BIP_GMAC_256	SUITE(0x000FAC, 12)
+#define WLAN_CIPHER_SUITE_BIP_CMAC_256	SUITE(0x000FAC, 13)
+#define WLAN_CIPHER_SUITE_SMS4		SUITE(0x001472, 1)
+\end{lstlisting}
+
+\subsubsection{Interface Management}\label{sec:Device Types / 802.11 Device / Device Operation / Interface Management}
+
+\paragraph{Querying Interfaces}\label{sec:Device Types / 802.11 Device / Device Operation / Interface Management / Querying Interfaces}
+
+The driver can retrieve information about existing interfaces with the VIRTIO_WIFI_CMD_GET_INTERFACES command.
+
+The device responds with an array of \field{struct virtio_wifi_interface} values of length \field{num_of_ifaces}.
+
+\devicenormative{\paragraph}{Querying Interfaces}{Device Types / 802.11 Device / Device Operation / Interface Management / Querying Interfaces}
+
+The device MUST NOT set field \field{ssid_len} to a value larger than \field{IEEE80211_MAX_SSID_LEN}.
+
+The device MUST terminate \field{ifname} with a NUL byte.
+
+\drivernormative{\paragraph}{Querying Interfaces}{Device Types / 802.11 Device / Device Operation / Interface Management / Querying Interfaces}
+
+The driver MUST check \field{ifname} for NUL terminating byte.
+
+\paragraph{Creating Interfaces}\label{sec:Device Types / 802.11 Device / Device Operation / Interface Management / Creating Interfaces}
+
+To create an interface, the driver submits a \field{struct virtio_wifi_interface} to the controlq with \field{code} set to VIRTIO_WIFI_CMD_NEW_INTERFACE and \field{iftype} set to the desired interface type.
+
+The device responds with a \field{struct virtio_wifi_interface} with updated fields indicating success or a \field{struct virtio_wifi_hdr} on failure.
+
+\begin{lstlisting}
+enum virtio_wifi_interface_flags {
+	VIRTIO_WIFI_INTERFACE_F_ASSOC = 0,
+	VIRTIO_WIFI_INTERFACE_F_IBSS_JOINED,
+	VIRTIO_WIFI_INTERFACE_F_IBSS_CREATOR,
+	VIRTIO_WIFI_INTERFACE_F_PS,
+	VIRTIO_WIFI_INTERFACE_F_S1G,
+	VIRTIO_WIFI_INTERFACE_F_IDLE,
+};
+
+struct virtio_wifi_interface {
+	struct virtio_wifi_hdr hdr;
+	/* enum virtio_wifi_iftype */
+	le32 iftype;
+	le32 index;
+  u8 ifname[16];
+	/* struct ieee80211_vif_cfg */
+	struct virtio_wifi_interface_cfg {
+		/* VIRTIO_WIFI_INTERFACE_F_X */
+		le32 flags;
+		le16 aid;
+		le16 eml_cap;
+		le16 eml_med_sync_delay;
+		le16 mld_capa_op;
+#define IEEE80211_BSS_ARP_ADDR_LIST_LEN 4
+		be32 arp_addr_list[IEEE80211_BSS_ARP_ADDR_LIST_LEN];
+		le32 arp_addr_cnt;
+		u8 ssid[IEEE80211_MAX_SSID_LEN];
+		le16 ssid_len;
+		u8 ap_addr[ETH_ALEN];
+	} cfg;
+	u8 addr[ETH_ALEN];
+	le16 reserved;
+	le32 driver_flags;
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{iftype}] Value of type \field{enum virtio_wifi_iftype}
+\item[\field{index}] Index in the wireless physical hardware
+\item[\field{ifname[16]}] Name, NUL terminated.
+\item[\field{addr[ETH_ALEN]}] Address
+\item[\field{driver_flags}] placeholder
+\end{description}
+
+\field{struct virtio_wifi_interface_cfg} fields:
+
+\begin{description}
+  \item[\field{flags}] Bitmask of VIRTIO_WIFI_INTERFACE_F_*
+  \item[\field{aid}] % TODO
+  \item[\field{eml_cap}] % TODO
+  \item[\field{eml_med_sync_delay}] % TODO
+  \item[\field{mld_capa_op}] % TODO
+  \item[\field{arp_addr_list[IEEE80211_BSS_ARP_ADDR_LIST_LEN]}] % TODO
+  \item[\field{arp_addr_cnt}] % TODO
+  \item[\field{ssid[IEEE80211_MAX_SSID_LEN]}] SSID
+  \item[\field{ssid_len}] Length of SSID
+  \item[\field{ap_addr[ETH_ALEN]}] % TODO
+\end{description}
+
+\drivernormative{\paragraph}{Creating Interfaces}{Device Types / 802.11 Device / Device Operation / Interface Management / Creating Interfaces}
+
+The driver MUST NOT set field \field{ssid_len} to a value larger than \field{IEEE80211_MAX_SSID_LEN}.
+
+The driver MUST terminate \field{ifname} with a NUL byte.
+
+\devicenormative{\paragraph}{Creating Interfaces}{Device Types / 802.11 Device / Device Operation / Interface Management / Creating Interfaces}
+
+The device MUST reply with VIRTIO_WIFI_S_BAD_MSG if it cannot support or interpret a specific configuration.
+
+The device MUST reply with VIRTIO_WIFI_S_BAD_MSG if \field{ifname} is not NUL terminated.
+
+\paragraph{Modifying Interfaces}\label{sec:Device Types / 802.11 Device / Device Operation / Interface Management / Modifying Interfaces}
+
+Support for modifying an interface is optional and negotiated with the VIRTIO_WIFI_F_CHANGE_INTERFACE feature.
+
+To modify an interface, the driver submits a \field{struct virtio_wifi_interface} to the controlq with \field{code} set to VIRTIO_WIFI_CMD_CHANGE_INTERFACE and \field{index} set to the appropriate interface index.
+
+The device responds with a \field{struct virtio_wifi_hdr} indicating success or failure.
+
+\devicenormative{\paragraph}{Device Operation}{Device Types / 802.11 Device / Device Operation / Interface Management / Modifying Interfaces}
+
+The device MUST support the VIRTIO_WIFI_CMD_CHANGE_INTERFACE command if the VIRTIO_WIFI_F_CHANGE_INTERFACE feature has been negotiated.
+
+The device MUST reply with VIRTIO_WIFI_S_BAD_MSG if it cannot support or interpret a specific configuration.
+
+The device MUST reply with VIRTIO_WIFI_S_BAD_MSG if \field{ifname} is not NUL terminated.
+
+\drivernormative{\paragraph}{Device Operation}{Device Types / 802.11 Device / Device Operation / Interface Management / Modifying Interfaces}
+
+The driver MUST NOT set field \field{ssid_len} to a value larger than \field{IEEE80211_MAX_SSID_LEN}.
+
+The driver MUST terminate \field{ifname} with a NUL byte.
+
+\paragraph{Deleting Interfaces}\label{sec:Device Types / 802.11 Device / Device Operation / Interface Management / Deleting Interfaces}
+
+To delete an interface, the driver submits a \field{struct virtio_wifi_hdr} to the controlq with \field{code} set to VIRTIO_WIFI_CMD_DELETE_INTERFACE and \field{index} set to the appropriate interface index.
+
+The device responds with a \field{struct virtio_wifi_hdr} indicating success or failure.
+
+\paragraph{Setting Operational State}\label{sec:Device Types / 802.11 Device / Device Operation / Interface Management / Setting Operational State}
+
+The command VIRTIO_WIFI_CMD_IF_OPERSTATE sets the operational state of an interface.
+
+The values of \field{enum virtio_wifi_if_operstate} correspond to the \field{ifOperStatus} object type of \hyperref[intro:rfc2863]{RFC2863 "Section 6. Interfaces Group Definitions"}.
+
+\begin{lstlisting}
+struct virtio_wifi_set_if_operstate {
+	struct virtio_wifi_hdr hdr;
+	le32 flags;
+	le32 change_mask;
+};
+
+enum virtio_wifi_if_operstate {
+	VIRTIO_WIFI_IF_OPER_UNKNOWN = 0,
+	VIRTIO_WIFI_IF_OPER_NOTPRESENT = 1,
+	VIRTIO_WIFI_IF_OPER_DOWN = 2,
+	VIRTIO_WIFI_IF_OPER_LOWERLAYERDOWN = 3,
+	VIRTIO_WIFI_IF_OPER_TESTING = 4,
+	VIRTIO_WIFI_IF_OPER_DORMANT = 5,
+	VIRTIO_WIFI_IF_OPER_UP = 6,
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{flags}] A bitmap flag of values to change.
+\item[\field{mask}] A bitmap mask of values to change.
+\end{description}
+
+\subsubsection{Triggering A Scan}\label{sec:Device Types / 802.11 Device / Device Operation / Scan}
+
+Scanning is an asynchronous operation: the driver requests a scan, and the device replies with VIRTIO_WIFI_EVENT_CODE_SCAN_RESULT events each with a scan result, and concludes the scan with VIRTIO_WIFI_EVENT_CODE_END_SCAN event for a successful scan or VIRTIO_WIFI_EVENT_CODE_CANCEL_SCAN to signify failure.
+
+The driver begins a scan by sending a \field{struct virtio_wifi_hdr} with \field{code} set to  VIRTIO_WIFI_CMD_TRIGGER_SCAN and \field{index} to the interface that wants to perform the scan. The device responds with VIRTIO_WIFI_S_OK if it has accepted the operation.
+
+For each scan result, the device notifies the driver with an asynchronous event with \field{code} as VIRTIO_WIFI_EVENT_CODE_SCAN_RESULT and \field{index} set to the interface index.
+
+The full event type is:
+
+\begin{lstlisting}
+
+enum virtio_wifi_bss_frame_type {
+  VIRTIO_WIFI_BSS_FTYPE_UNKNOWN,
+  VIRTIO_WIFI_BSS_FTYPE_BEACON,
+  VIRTIO_WIFI_BSS_FTYPE_PRESP,
+  VIRTIO_WIFI_BSS_FTYPE_S1G_BEACON,
+};
+
+struct virtio_wifi_scan_result {
+	struct virtio_wifi_event hdr;
+	/* the TSF sent by the peer in the beacon/probe response (or 0) */
+	le64 tsf;
+	/* frame type (if known) enum virtio_wifi_bss_frame_type */
+	le32 ftype;
+	/* the capability field sent by the peer */
+	le16 capability;
+	/* the beacon interval announced by the peer */
+	le16 beacon_interval;
+	le32 band;
+	le32 center_freq;
+	le32 freq_offset;
+	le16 hw_value;
+	u8 bssid[ETH_ALEN];
+	le32 signal;
+};
+
+enum virtio_wifi_scan_result_field {
+  VIRTIO_WIFI_SCAN_RESULT_IE = 0,
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{tsf}] the Timing synchronization function (TSF) sent by the peer, or zero if not known
+\item[\field{ftype}] frame type, if known
+\item[\field{capability}] The capability field sent by the peer
+\item[\field{beacon_interval}] The beacon interval announced by the peer
+\item[\field{band}] The frequency band value.
+\item[\field{center_freq}] Center frequency in MHz
+\item[\field{freq_offset}] Offset from \field{center_freq} in KHz
+\item[\field{hw_value}] Hardware-specific value for the channel
+\item[\field{bssid}] basic service set identifier (BSSID)
+\item[\field{signal}] Signal strength value expressed in mBm
+\item[\field{VIRTIO_WIFI_SCAN_RESULT_IE}] contains the scan result's Information Element (IE).
+\end{description}
+
+\subsubsection{Association}\label{sec:Device Types / 802.11 Device / Device Operation / Association}
+
+The driver sends a \field{struct virtio_wifi_association_request} with the header \field{code} set to VIRTIO_WIFI_CMD_ASSOCIATE and the header \field{index} set to the interface index.
+
+The device responds with VIRTIO_WIFI_S_OK if it has accepted the operation.
+
+\begin{lstlisting}
+struct virtio_wifi_association_request {
+	struct virtio_wifi_event hdr;
+	u8 mac[ETH_ALEN];
+	le16 ssid_len;
+	u8 ssid[IEEE80211_MAX_SSID_LEN];
+	le32 freq;
+	le32 freq_offset;
+	le32 wpa_versions;
+	le32 cipher_group;
+	le32 n_ciphers_pairwise;
+	le32 ciphers_pairwise[MAX_NR_CIPHER_SUITES];
+	le32 n_akm_suites;
+	le32 akm_suites[MAX_NUM_AKM_SUITES];
+	le32 padding0;
+};
+
+enum virtio_wifi_association_request_field {
+  VIRTIO_WIFI_ASSOC_REQ_IE = 0,
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{mac}] The MAC address to associate with
+\item[\field{ssid_len}] The length of SSID
+\item[\field{ssid}] The SSID
+\item[\field{freq}] % TODO
+\item[\field{freq_offset}] % TODO
+\item[\field{wpa_versions}] bitmask of enabled \hyperref[def:Device Types / 802.11 Device / Device Operation / Common Definitions / Interface Types / WPA versions]{WPA versions}
+\item[\field{cipher_group}] % TODO
+\item[\field{n_ciphers_pairwise}] % TODO
+\item[\field{ciphers_pairwise}] % TODO
+\item[\field{n_akm_suites}] % TODO
+\item[\field{akm_suites}] % TODO
+\item[\field{VIRTIO_WIFI_ASSOC_REQ_IE}] contains the association requests's Information Element (IE) and is optional.
+\end{description}
+
+The device responds with asynchronous VIRTIO_WIFI_EVENT_CODE_ASSOCIATE or
+	VIRTIO_WIFI_EVENT_CODE_ASSOCIATE_TIMED_OUT events.
+
+The VIRTIO_WIFI_EVENT_CODE_ASSOCIATE event has the type:
+
+\begin{lstlisting}
+struct virtio_wifi_association_response {
+	struct virtio_wifi_event hdr;
+	/* placeholder */
+	le32 uapsd_queues;
+	le32 padding0;
+};
+
+enum virtio_wifi_association_response_field {
+  VIRTIO_WIFI_ASSOC_RESP_FRAME = 0,
+  VIRTIO_WIFI_ASSOC_RESP_IES,
+};
+\end{lstlisting}
+
+\begin{description}
+  \item[\field{VIRTIO_WIFI_ASSOC_RESP_FRAME}] contains the association response's 802.11 frame and is optional.
+
+\item[\field{VIRTIO_WIFI_ASSOC_RESP_IES}] contains the association response's Information Element (IE) and is optional.
+\end{description}
+
+To disassociate, the driver sends a \field{struct virtio_wifi_disconnect_request} with \field{code} set to VIRTIO_WIFI_CMD_DISASSOCIATE.
+
+The device sends an asynchronous VIRTIO_WIFI_EVENT_CODE_DISASSOCIATE event whenever a disassociation happens.
+
+\subsubsection{Authentication}\label{sec:Device Types / 802.11 Device / Device Operation / Authentication}
+
+Support for offloading authentication to the device is optional and negotiated with the VIRTIO_WIFI_F_AUTHENTICATE feature.
+
+The driver sends a \field{struct virtio_wifi_authentication_request} with the header \field{code} set to VIRTIO_WIFI_CMD_AUTHENTICATE and the header \field{index} set to the interface index.
+
+The device responds with VIRTIO_WIFI_S_OK if it has accepted the operation.
+
+\begin{lstlisting}
+struct virtio_wifi_authentication_request {
+	struct virtio_wifi_event hdr;
+	u8 mac[ETH_ALEN];
+	le16 ssid_len;
+	u8 ssid[IEEE80211_MAX_SSID_LEN];
+	le32 freq;
+	le32 freq_offset;
+	le32 wpa_versions;
+	le32 cipher_group;
+	le32 n_ciphers_pairwise;
+	le32 ciphers_pairwise[MAX_NR_CIPHER_SUITES];
+	le32 n_akm_suites;
+	le32 akm_suites[MAX_NUM_AKM_SUITES];
+	u8 privacy;
+	u8 padding[3];
+};
+
+enum virtio_wifi_authentication_request_field {
+  VIRTIO_WIFI_AUTH_REQ_AUTH_TYPE = 0,
+  VIRTIO_WIFI_AUTH_REQ_IE,
+};
+\end{lstlisting}
+
+\begin{description}
+  \item[\field{VIRTIO_WIFI_AUTH_AUTH_TYPE}] contains the authentication type of type \hyperref[def:Device Types / 802.11 Device / Device Operation / Common Definitions / Interface Types / enum virtio_wifi_auth_type]{\field{enum virtio_wifi_auth_type}} and is optional. If omitted, it is assumed it is assigned automatically.
+\item[\field{VIRTIO_WIFI_AUTH_REQ_IE}] contains the authentication requests's Information Element (IE) and is optional.
+\end{description}
+
+The device responds with asynchronous VIRTIO_WIFI_EVENT_CODE_AUTHENTICATE or
+	VIRTIO_WIFI_EVENT_CODE_AUTHENTICATE_TIMED_OUT events.
+
+To deauthenticate, the driver sends a \field{struct virtio_wifi_disconnect_request} with \field{code} set to VIRTIO_WIFI_CMD_DEAUTHENTICATE.
+
+The device sends an asynchronous VIRTIO_WIFI_EVENT_CODE_DEAUTHENTICATE event whenever a deauthentication happens.
+
+\devicenormative{\subsubsection}{Device Operation}{Device Types / 802.11 Device / Device Operation / Authentication}
+
+The device MUST respond to VIRTIO_WIFI_CMD_AUTHENTICATE or VIRTIO_WIFI_CMD_DEAUTHENTICATE with VIRTIO_WIFI_S_NOT_SUPP if the VIRTIO_WIFI_F_AUTHENTICATE feature has not been negotiated.
+
+The device MUST NOT send VIRTIO_WIFI_EVENT_CODE_AUTHENTICATE, VIRTIO_WIFI_EVENT_CODE_AUTHENTICATE_TIMED_OUT or VIRTIO_WIFI_EVENT_CODE_DEAUTHENTICATE events if the VIRTIO_WIFI_F_AUTHENTICATE feature has not been negotiated.
+
+\subsubsection{Connection}\label{sec:Device Types / 802.11 Device / Device Operation / Connection}
+
+The device notifies the driver with asynchronous VIRTIO_WIFI_EVENT_CODE_CONNECT or
+	VIRTIO_WIFI_EVENT_CODE_DISCONNECT events when a connection change happens.
+
+\begin{lstlisting}
+struct virtio_wifi_connection_response {
+	struct virtio_wifi_event hdr;
+	u8 mac[ETH_ALEN];
+	le16 status_code;
+};
+
+enum virtio_wifi_connection_response_field {
+  VIRTIO_WIFI_CONN_REQ_IE = 0,
+  VIRTIO_WIFI_CONN_RESP_IE,
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{VIRTIO_WIFI_CONN_REQ_IE}] contains the connection requests's Information Element (IE) and is optional.
+\item[\field{VIRTIO_WIFI_CONN_RESP_IE}] contains the connection response's Information Element (IE) and is optional.
+\end{description}
+
+\begin{lstlisting}
+struct virtio_wifi_disconnection_response {
+	struct virtio_wifi_event hdr;
+	le16 reason_code;
+	u8 disconnected_by_ap;
+  u8 padding[5];
+  le64 ie_len
+};
+
+enum virtio_wifi_disconnection_response_field {
+  VIRTIO_WIFI_DISCONN_RESP_IE = 0,
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{reason_code}] 802.11 reason code as defined in \hyperref[intro:IEEE 802.11]{802.11 spec}.
+\item[\field{disconnected_by_ap}] if set to 1, indicates that the disconnect event was due to the Access Point disconnecting the station. Zero otherwise.
+\item[\field{VIRTIO_WIFI_DISCONN_RESP_IE}] contains the disconnection response's Information Element (IE) and is optional.
+\end{description}
+
+\paragraph{Connect command}\label{def:Device Types / 802.11 Device / Device Operation / Connection / VIRTIO_WIFI_CMD_CONNECT}
+
+If the feature VIRTIO_WIFI_F_CONNECT has been negotiated, the driver can request connection with the VIRTIO_WIFI_CMD_CONNECT command by sending a \field{struct virtio_wifi_authentication_request}.
+
+\devicenormative{\subsubsection}{Device Operation}{Device Types / 802.11 Device / Device Operation / Connection}
+
+The device MUST respond to VIRTIO_WIFI_CMD_CONNECT with VIRTIO_WIFI_S_NOT_SUPP if the VIRTIO_WIFI_F_CONNECT feature has not been negotiated.
+
+\subsubsection{Access Point Management}\label{sec:Device Types / 802.11 Device / Device Operation / Access Point Management}
+
+Access point support is optional and negotiated with the VIRTIO_WIFI_F_START_AP feature.
+
+\paragraph{Starting an Access Point}\label{sec:Device Types / 802.11 Device / Device Operation / Access Point Management / Starting an Access Point}
+
+The command VIRTIO_WIFI_CMD_START_AP starts an access point.
+
+\begin{lstlisting}
+struct virtio_wifi_beacon {
+	struct virtio_wifi_hdr hdr;
+	struct virtio_wifi_channel channel;
+	le32 beacon_interval;
+	le32 beacon_rate;
+	le32 wpa_versions;
+	/* enum virtio_wifi_freq_band */
+	le32 band;
+	le32 dtim_period;
+	le32 cipher_group;
+	le32 n_ciphers_pairwise;
+	le32 ciphers_pairwise[MAX_NR_CIPHER_SUITES];
+	le32 n_akm_suites;
+	le32 akm_suites[MAX_NUM_AKM_SUITES];
+	u8 privacy;
+	u8 padding[3];
+};
+
+enum virtio_wifi_beacon_field {
+	VIRTIO_WIFI_BEACON_HEAD = 0,
+	VIRTIO_WIFI_BEACON_TAIL,
+	VIRTIO_WIFI_BEACON_IES,
+	VIRTIO_WIFI_BEACON_IES_PROBE_RESP,
+	VIRTIO_WIFI_BEACON_IES_ASSOC_RESP,
+	VIRTIO_WIFI_BEACON_PROBE_RESP,
+	VIRTIO_WIFI_BEACON_SSID,
+	VIRTIO_WIFI_BEACON_AUTH_TYPE,
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{channel}] Channel information
+\item[\field{beacon_interval}] the beacon interval to use
+\item[\field{beacon_rate}] the beacon bitrate to use
+\item[\field{wpa_versions}] bitmask of enabled \hyperref[def:Device Types / 802.11 Device / Device Operation / Common Definitions / Interface Types / WPA versions]{WPA versions}
+\item[\field{band}] The frequency band value.
+\item[\field{dtim_period}] DTIM period
+\item[\field{cipher_group}] % TODO
+\item[\field{n_ciphers_pairwise}] % TODO
+\item[\field{ciphers_pairwise}] % TODO
+\item[\field{n_akm_suites}] % TODO
+\item[\field{akm_suites}] % TODO
+\item[\field{VIRTIO_WIFI_BEACON_HEAD}] contains head portion of beacon (before TIM IE)
+\item[\field{VIRTIO_WIFI_BEACON_TAIL}] contains tail portion of beacon (before TIM IE)
+\item[\field{VIRTIO_WIFI_BEACON_IES}] contains extra Information Elements to add to beacon frames and is optional
+\item[\field{VIRTIO_WIFI_BEACON_IES_PROBE_RESP}] contains extra Information Elements to add to Probe Response frames and is optional
+\item[\field{VIRTIO_WIFI_BEACON_IES_ASSOC_RESP}] contains extra Information Elements to add to Association/Reassociation Response frames and is optional
+\item[\field{VIRTIO_WIFI_BEACON_PROBE_RESP}] contains Probe Response
+\item[\field{VIRTIO_WIFI_BEACON_SSID}] contains SSID to be used and is optional
+\item[\field{VIRTIO_WIFI_BEACON_AUTH_TYPE}] contains the authentication type of type \hyperref[def:Device Types / 802.11 Device / Device Operation / Common Definitions / Interface Types / enum virtio_wifi_auth_type]{\field{enum virtio_wifi_auth_type}} and is optional. If omitted, it is assumed it is assigned automatically.
+\end{description}
+
+\paragraph{Access Point station notifications}\label{sec:Device Types / 802.11 Device / Device Operation / Access Point Management / Access Point station notifications}
+
+After an access point has started operation, the device can respond with asynchronous VIRTIO_WIFI_EVENT_CODE_NEW_STATION or VIRTIO_WIFI_EVENT_CODE_DELETE_STATION events.
+
+The VIRTIO_WIFI_EVENT_CODE_NEW_STATION and VIRTIO_WIFI_EVENT_CODE_DELETE_STATION events have the type:
+
+\begin{lstlisting}
+struct virtio_wifi_station_change {
+	struct virtio_wifi_event hdr;
+	u8 mac[ETH_ALEN];
+	u8 padding[2];
+	le64 ie_len;
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{mac}] The MAC address of the station.
+\item[\field{ie_len}] The length of the Information Element following \field{struct virtio_wifi_station_change} % TODO should this be a TLV?
+\end{description}
+
+\paragraph{Stopping an Access Point}\label{sec:Device Types / 802.11 Device / Device Operation / Access Point Management / Stopping an Access Point}
+
+The command VIRTIO_WIFI_CMD_STOP_AP stops an access point.
+
+\devicenormative{\subsubsection}{Device Operation}{Device Types / 802.11 Device / Device Operation / Access Point Management / Starting an Access Point}
+
+The device MUST respond to VIRTIO_WIFI_CMD_START_AP or VIRTIO_WIFI_CMD_STOP_AP with VIRTIO_WIFI_S_NOT_SUPP if the VIRTIO_WIFI_F_START_AP feature has not been negotiated.
+
+The device MUST NOT send VIRTIO_WIFI_EVENT_CODE_NEW_STATION or VIRTIO_WIFI_EVENT_CODE_DELETE_STATION events if the VIRTIO_WIFI_F_START_AP feature has not been negotiated.
+
+\subsubsection{Registering Reception of Specific 802.11 Frames}\label{sec:Device Types / 802.11 Device / Device Operation / Registering Reception of Specific 802.11 Frames}
+
+Support for registering reception of 802.11 frames is optional and negotiated with the VIRTIO_WIFI_F_REGISTER_FRAME feature.
+
+A driver can request to receive specific 802.11 management frames with the command VIRTIO_WIFI_CMD_REGISTER_FRAME.
+
+\begin{lstlisting}
+struct virtio_wifi_register_frame {
+	struct virtio_wifi_hdr hdr;
+	le16 ftype;
+	le16 stype;
+};
+
+/* source: include/linux/ieee80211.h */
+
+#define IEEE80211_FTYPE_MGMT            0x0000
+#define IEEE80211_FTYPE_CTL             0x0004
+#define IEEE80211_FTYPE_DATA            0x0008
+#define IEEE80211_FTYPE_EXT             0x000c
+
+/* management */
+#define IEEE80211_STYPE_ASSOC_REQ       0x0000
+#define IEEE80211_STYPE_ASSOC_RESP      0x0010
+#define IEEE80211_STYPE_REASSOC_REQ     0x0020
+#define IEEE80211_STYPE_REASSOC_RESP    0x0030
+#define IEEE80211_STYPE_PROBE_REQ       0x0040
+#define IEEE80211_STYPE_PROBE_RESP      0x0050
+#define IEEE80211_STYPE_BEACON          0x0080
+#define IEEE80211_STYPE_ATIM            0x0090
+#define IEEE80211_STYPE_DISASSOC        0x00A0
+#define IEEE80211_STYPE_AUTH            0x00B0
+#define IEEE80211_STYPE_DEAUTH          0x00C0
+#define IEEE80211_STYPE_ACTION          0x00D0
+
+/* control */
+#define IEEE80211_STYPE_TRIGGER         0x0020
+#define IEEE80211_STYPE_CTL_EXT         0x0060
+#define IEEE80211_STYPE_BACK_REQ        0x0080
+#define IEEE80211_STYPE_BACK            0x0090
+#define IEEE80211_STYPE_PSPOLL          0x00A0
+#define IEEE80211_STYPE_RTS             0x00B0
+#define IEEE80211_STYPE_CTS             0x00C0
+#define IEEE80211_STYPE_ACK             0x00D0
+#define IEEE80211_STYPE_CFEND           0x00E0
+#define IEEE80211_STYPE_CFENDACK        0x00F0
+
+/* data */
+#define IEEE80211_STYPE_DATA                    0x0000
+#define IEEE80211_STYPE_DATA_CFACK              0x0010
+#define IEEE80211_STYPE_DATA_CFPOLL             0x0020
+#define IEEE80211_STYPE_DATA_CFACKPOLL          0x0030
+#define IEEE80211_STYPE_NULLFUNC                0x0040
+#define IEEE80211_STYPE_CFACK                   0x0050
+#define IEEE80211_STYPE_CFPOLL                  0x0060
+#define IEEE80211_STYPE_CFACKPOLL               0x0070
+#define IEEE80211_STYPE_QOS_DATA                0x0080
+#define IEEE80211_STYPE_QOS_DATA_CFACK          0x0090
+#define IEEE80211_STYPE_QOS_DATA_CFPOLL         0x00A0
+#define IEEE80211_STYPE_QOS_DATA_CFACKPOLL      0x00B0
+#define IEEE80211_STYPE_QOS_NULLFUNC            0x00C0
+#define IEEE80211_STYPE_QOS_CFACK               0x00D0
+#define IEEE80211_STYPE_QOS_CFPOLL              0x00E0
+#define IEEE80211_STYPE_QOS_CFACKPOLL           0x00F0
+
+/* extension, added by 802.11ad */
+#define IEEE80211_STYPE_DMG_BEACON              0x0000
+#define IEEE80211_STYPE_S1G_BEACON              0x0010
+\end{lstlisting}
+
+\begin{description}
+\item[\field{ftype}] contains the frame type.
+\item[\field{stype}] contains the frame subtype.
+\end{description}
+
+The device responds with a \field{struct virtio_wifi_hdr} indicating success or failure.
+
+\devicenormative{\subsubsection}{Device Operation}{Device Types / 802.11 Device / Device Operation / Registering Reception of Specific 802.11 Frames}
+
+The device MUST respond to VIRTIO_WIFI_CMD_REGISTER_FRAME with VIRTIO_WIFI_S_NOT_SUPP if the VIRTIO_WIFI_F_REGISTER_FRAME feature has not been negotiated.
+
+\subsubsection{Key Management}\label{sec:Device Types / 802.11 Device / Device Operation / Key Management}
+
+Common key structure:
+
+\begin{lstlisting}
+struct virtio_wifi_key {
+	struct virtio_wifi_hdr hdr;
+	u8 mac[ETH_ALEN];
+	le32 cipher;
+#define VIRTIO_WIFI_KEY_F_DEFAULT_UNI (1 << 0)
+#define VIRTIO_WIFI_KEY_F_DEFAULT_MULTI (1 << 1)
+#define VIRTIO_WIFI_KEY_F_DEFAULT_MGMT (1 << 2)
+#define VIRTIO_WIFI_KEY_F_DEFAULT (1 << 3)
+#define VIRTIO_WIFI_KEY_F_IDX (1 << 4)
+#define VIRTIO_WIFI_KEY_F_TYPE (1 << 5)
+	le16 flags;
+	u8 pairwise;
+	u8 key_index;
+};
+
+enum virtio_wifi_key_field {
+  VIRTIO_WIFI_KEY_DATA = 0,
+  VIRTIO_WIFI_KEY_SEQ,
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{flags}] bitmask of VIRTIO_WIFI_KEY_F_*.
+\item[\field{cipher}] selects the cipher suite.
+\item[\field{VIRTIO_WIFI_KEY_DATA}] contains the key material.
+\item[\field{VIRTIO_WIFI_KEY_SEQ}] contains the key sequence counter and is only used with VIRTIO_WIFI_CMD_GET_KEY.
+\end{description}
+
+\begin{description}
+\item[\field{VIRTIO_WIFI_KEY_F_DEFAULT_UNI}] key is default unicast key.
+\item[\field{VIRTIO_WIFI_KEY_F_DEFAULT_MULTI}] key is default multicast key.
+\item[\field{VIRTIO_WIFI_KEY_F_DEFAULT_MGMT}] key is default management key.
+\item[\field{VIRTIO_WIFI_KEY_F_DEFAULT}] key is default key.
+\item[\field{VIRTIO_WIFI_KEY_F_IDX}] Key contains index information in \field{key_index} field.
+\item[\field{VIRTIO_WIFI_KEY_F_TYPE}] Key contains type information in \field{pairwise} field.
+\end{description}
+
+\paragraph{Querying Keys}\label{sec:Device Types / 802.11 Device / Device Operation / Key Management / Querying keys}
+
+To retrieve a specific key, the driver submits a \field{struct virtio_wifi_key} along with key and sequence bytes to the controlq with \field{code} set to VIRTIO_WIFI_CMD_GET_KEY.
+
+The device responds with a \field{struct virtio_wifi_key} containing the requested key.
+
+\paragraph{Adding Keys}\label{sec:Device Types / 802.11 Device / Device Operation / Key Management / Adding keys}
+
+To add a key, the driver submits a \field{struct virtio_wifi_key} along with key and sequence bytes to the controlq with \field{code} set to VIRTIO_WIFI_CMD_ADD_KEY.
+
+The device responds with a \field{struct virtio_wifi_hdr} indicating success or failure.
+
+\paragraph{Deleting Keys}\label{sec:Device Types / 802.11 Device / Device Operation / Key Management / Deleting keys}
+
+To delete a key, the driver submits a \field{struct virtio_wifi_key} (setting only fields \field{key_index} and \field{pairwise}) to the controlq with \field{code} set to VIRTIO_WIFI_CMD_DEL_KEY.
+
+The device responds with a \field{struct virtio_wifi_hdr} indicating success or failure.
+
+\paragraph{Modifying Keys}\label{sec:Device Types / 802.11 Device / Device Operation / Key Management / Modifying keys}
+
+To modify key properties \field{unicast} and \field{multicast}, the driver submits a \field{struct virtio_wifi_key} (setting only fields \field{key_index}, \field{unicast} and \field{multicast}) to the controlq with \field{code} set to VIRTIO_WIFI_CMD_SET_KEY.
+
+The device responds with a \field{struct virtio_wifi_hdr} indicating success or failure.
+
+\subsubsection{Sending Packets (TX)}\label{sec:Device Types / 802.11 Device / Device Operation / Packet TX}
+
+The driver writes a \field{struct virtio_wifi_hdr} with the \field{index} set to the interface of the packet, followed by the packet data.
+
+\field{code} can be either VIRTIO_WIFI_802_3 or VIRTIO_WIFI_802_11.
+
+\subsubsection{Receiving Packets (RX)}\label{sec:Device Types / 802.11 Device / Device Operation / Packet RX}
+
+The driver reads a \field{struct virtio_wifi_hdr} with the \field{index} set to the interface of the packet, followed by the packet data.
+
+\field{code} can be either VIRTIO_WIFI_802_3 or VIRTIO_WIFI_802_11.
diff --git a/device-types/wifi/device-conformance.tex b/device-types/wifi/device-conformance.tex
new file mode 100644
index 0000000..4fb742e
--- /dev/null
+++ b/device-types/wifi/device-conformance.tex
@@ -0,0 +1,15 @@
+\conformance{\subsection}{802.11 Device Conformance}\label{sec:Conformance / Device Conformance / 802.11 Device Conformance}
+
+An 802.11 device MUST conform to the following normative statements:
+
+\begin{itemize}
+\item \ref{devicenormative:Device Types / 802.11 Device / Device Operation}
+\item \ref{devicenormative:Device Types / 802.11 Device / Device Operation / Querying Physical Properties}
+\item \ref{devicenormative:Device Types / 802.11 Device / Device Operation / Interface Management / Creating Interfaces}
+\item \ref{devicenormative:Device Types / 802.11 Device / Device Operation / Interface Management / Querying Interfaces}
+\item \ref{devicenormative:Device Types / 802.11 Device / Device Operation / Interface Management / Modifying Interfaces}
+\item \ref{devicenormative:Device Types / 802.11 Device / Device Operation / Authentication}
+\item \ref{devicenormative:Device Types / 802.11 Device / Device Operation / Connection}
+\item \ref{devicenormative:Device Types / 802.11 Device / Device Operation / Access Point Management / Starting an Access Point}
+\item \ref{devicenormative:Device Types / 802.11 Device / Device Operation / Registering Reception of Specific 802.11 Frames}
+\end{itemize}
diff --git a/device-types/wifi/driver-conformance.tex b/device-types/wifi/driver-conformance.tex
new file mode 100644
index 0000000..9cdbbc8
--- /dev/null
+++ b/device-types/wifi/driver-conformance.tex
@@ -0,0 +1,10 @@
+\conformance{\subsection}{802.11 Driver Conformance}\label{sec:Conformance / Driver Conformance / 802.11 Driver Conformance}
+
+An 802.11 driver MUST conform to the following normative statements:
+
+\begin{itemize}
+\item \ref{drivernormative:Device Types / 802.11 Device / Device Operation}
+\item \ref{drivernormative:Device Types / 802.11 Device / Device Operation / Interface Management / Querying Interfaces}
+\item \ref{drivernormative:Device Types / 802.11 Device / Device Operation / Interface Management / Creating Interfaces}
+\item \ref{drivernormative:Device Types / 802.11 Device / Device Operation / Interface Management / Modifying Interfaces}
+\end{itemize}
diff --git a/introduction.tex b/introduction.tex
index 9a9cbde..3e7337d 100644
--- a/introduction.tex
+++ b/introduction.tex
@@ -67,6 +67,9 @@ \section{Normative References}\label{sec:Normative References}
 	IEEE 802 Ethertypes,
 	\newline\url{https://www.iana.org/assignments/ieee-802-numbers/ieee-802-numbers.xhtml},
 	IANA\\
+	\phantomsection\label{intro:IEEE 802.11}\textbf{[IEEE 802.11]} &
+	IEEE Standard for Wireless Local Area Networks,
+	\newline\url{http://www.ieee802.org/11/}\\
 	\phantomsection\label{intro:IANA Protocol Numbers}\textbf{[IANA Protocol Numbers]} &
 	IANA Protocol Numbers,
 	\newline\url{https://www.iana.org/assignments/protocol-numbers},
@@ -180,6 +183,8 @@ \section{Normative References}\label{sec:Normative References}
     Leiba, B., "Ambiguity of Uppercase vs Lowercase in RFC 2119 Key Words", BCP
     14, RFC 8174, DOI 10.17487/RFC8174, May 2017
         \newline\url{http://www.ietf.org/rfc/rfc8174.txt}\\
+	\phantomsection\label{intro:rfc2863}\textbf{[RFC2863]} &
+    McCloghrie, K. and F. Kastenholz, "The Interfaces Group MIB", RFC 2863, DOI 10.17487/RFC2863, June 2000, \newline\url{https://www.rfc-editor.org/info/rfc2863}\\
 	\phantomsection\label{intro:EPOCH}\textbf{[EPOCH]} &
     POSIX.1-2024, Base Definitions, Seconds Since the Epoch
 	\newline\url{https://pubs.opengroup.org/onlinepubs/9799919799/basedefs/V1_chap04.html#tag_04_19}\\

-- 
Git-157)

