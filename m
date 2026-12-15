Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA482606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 02:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1ZshUQ2X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqJFtTJF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aOKv7739aukfa2SsZhowhJMgYgBzA7NkvlqeYqiBz20=; b=1ZshUQ2XGZvrXuT1Wn6Go0ZCP4
	jt9PQyDd1ad3Ouc+wP1yXB1PdB8+iw+fy40xqmPZVbPbvUug8G/XpDVdyvR3hZeCDZWsV8aM0bhrv
	hJF/mrQhLnJrWDDJDUo4eU3BUB05YMiLFrj970mbcLfZ2HATC77yCnR0hCRSnixZMsvGkTRJ87Q8t
	+JKRNMqb9cL5OR8A/8yLHDoUSThi5bKLuklMXsD++iUyO3RkEXoobbQdLErCibefi+WW7w/zeXLWk
	byyOU/Fpx8yG2ZD/Kd60iSilT4T8rQJcPji+JLJZAcX7qDWMrep2D75rn/7c1DlMTP+Jc3ubHng59
	X6OznLOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIWo-00000009TXE-1yz8;
	Tue, 15 Dec 2026 02:44:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIWn-00000009TWo-1pFY
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 02:44:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C9C8B41AEC;
	Tue, 15 Dec 2026 02:44:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 734531F00936;
	Tue, 15 Dec 2026 02:44:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302672;
	bh=O3ErbZAYGOWvMcteuZyIXWpNjZYTSGZmr3CfhNJ2H1Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fqJFtTJFt9G03Rk68/GxK+02O8TUj5Xxet3FIn78hWttTu1C/tpkc5YcctXkyc/BO
	 HZvhYvn1obE+REiFbsl6C8dzps7uvT4ig0/J56ZVlMaDRF1eLnp8UvfgMPMonQUWTD
	 2bOH2Te0et6jPmYwRpXblkRj2Cl0Kf54JCSzPNz1BGCHANRKcpx2hrnl6y+SyN0+5o
	 9iyeEoOiiXg1DZ9F2l9FHysgEEl+9KM+6T1QhBLCySgip8YaxZBwDbiLGeDRHceB33
	 Mv/8WsrMFSwuumySUNgO2IW7mXpsuaMC0QIKZcJ/SoLZhNLB417j6090A7Xt5pmVAV
	 4iCwPJlmiGbEg==
Message-ID: <sashiko-outbox-269842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] arm64: dts: amlogic: c3: Add tempsensor
 controller node
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261215-c3-thermal-v5-2-6f240546e666@amlogic.com>
References: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
 <20261215-c3-thermal-v5-2-6f240546e666@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:44:32 +0000
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,NORMAL_HTTP_TO_IP,NUMERIC_HTTP_ADDR,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIGFybTY0OiBkdHM6IGFtbG9n
aWM6IGMzOiB0cmlwLXBvaW50IG5vZGVzIHVzZSB1bml0IGFkZHJlc3NlcwogIHdpdGhvdXQgcmVn
Ci0gW0xvd10gYXJtNjQ6IGR0czogYW1sb2dpYzogYzM6IGNwdV90c2Vuc29yIHJlZyBzaXplIHNt
YWxsZXIgdGhhbgogIHJlZ21hcCBtYXhfcmVnaXN0ZXIKLS0KCmNvbW1pdCAyMjY3ZWU2M2I0MjVh
OGZiYjQzMjk3NjhmOTk2ZmM0ZjVhNDg2ZWIyCkF1dGhvcjogWGlhbndlaSBaaGFvIDx4aWFud2Vp
LnpoYW9AYW1sb2dpYy5jb20+Cgphcm02NDogZHRzOiBhbWxvZ2ljOiBjMzogQWRkIHRlbXBzZW5z
b3IgY29udHJvbGxlciBub2RlCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBjcHVfdHNlbnNvciBub2Rl
IHVzaW5nIHRoZSBhbWxvZ2ljLHQ3LXRoZXJtYWwgZmFsbGJhY2sKY29tcGF0aWJsZSBhbmQgZGVm
aW5lcyB0aGUgc29jX3RoZXJtYWwgdGhlcm1hbCB6b25lIGZvciBBbWxvZ2ljIEMzLgoKPiBkaWZm
IC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL2FtbG9naWMtYzMuZHRzaSBiL2Fy
Y2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxvZ2ljLWMzLmR0c2kKPiBpbmRleCA0ZTY3NTdh
NTdmYjlhLi43NDYzOWY4MDQ2ZGI1IDEwMDY0NAo+IC0tLSBhL2FyY2gvYXJtNjQvYm9vdC9kdHMv
YW1sb2dpYy9hbWxvZ2ljLWMzLmR0c2kKPiArKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9n
aWMvYW1sb2dpYy1jMy5kdHNpCj4gQEAgLTc1Nyw2ICs3NTcsMTkgQEAgY2xrY19wbGw6IGNsb2Nr
LWNvbnRyb2xsZXJAODAwMCB7Cj4gIAkJCQkJICAgICAgImZpeCI7Cj4gIAkJCX07Cj4gIAo+ICsJ
CQljcHVfdHNlbnNvcjogdGVtcGVyYXR1cmUtc2Vuc29yQDIwMDAwIHsKPiArCQkJCWNvbXBhdGli
bGUgPSAiYW1sb2dpYyxjMy1jcHUtdGhlcm1hbCIsCj4gKwkJCQkJICAgICAiYW1sb2dpYyx0Ny10
aGVybWFsIjsKPiArCQkJCXJlZyA9IDwweDAgMHgyMDAwMCAweDAgMHg1MD47CgpbU2V2ZXJpdHk6
IExvd10KSXMgdGhlIDB4NTAtYnl0ZSByZWcgc2l6ZSB0b28gc21hbGwgZm9yIHRoZSBhbWxvZ2lj
LHQ3LXRoZXJtYWwgZHJpdmVyPwoKYW1sb2dpY190aGVybWFsX3JlZ21hcF9jb25maWdfZzEyYSBz
ZXRzIG1heF9yZWdpc3RlciB0byBUU0VOU09SX1NUQVQ5CigweDY0KSwgc3Bhbm5pbmcgMHg2OCBi
eXRlcy4gIEJlY2F1c2UgZGV2bV9yZWdtYXBfaW5pdF9tbWlvKCkgZG9lcyBub3QKYm91bmQgYWNj
ZXNzZXMgYnkgdGhlIERUIHJlc291cmNlIHNpemUsIHJlYWRpbmcgdGhlIHJlZ21hcCBkZWJ1Z2Zz
CnJlZ2lzdGVycyBmaWxlIHJlYWRzIG9mZnNldHMgMHg1MC4uMHg2NCBwYXN0IHRoZSBkZWNsYXJl
ZCByZWcgd2luZG93LgoKU2hvdWxkIHRoZSByZWcgc2l6ZSBjb3ZlciB0aHJvdWdoIFRTRU5TT1Jf
U1RBVDkgKGF0IGxlYXN0IDB4NjgpIGlmIHRob3NlCnJlZ2lzdGVycyBiZWxvbmcgdG8gdGhpcyBi
bG9jaywgb3Igc2hvdWxkIHRoZSBkcml2ZXIncyBtYXhfcmVnaXN0ZXIgbWF0Y2g/CgpbIC4uLiBd
Cgo+ICsJCQl0cmlwcyB7Cj4gKwkJCQljcHVfc3dpdGNoX29uOiB0cmlwLXBvaW50QDAgewo+ICsJ
CQkJCXRlbXBlcmF0dXJlID0gPDYwMDAwPjsKPiArCQkJCQloeXN0ZXJlc2lzID0gPDIwMDA+Owo+
ICsJCQkJCXR5cGUgPSAicGFzc2l2ZSI7Cj4gKwkJCQl9Owo+ICsKPiArCQkJCWNwdV9jb250cm9s
OiB0cmlwLXBvaW50QDEgewo+ICsJCQkJCXRlbXBlcmF0dXJlID0gPDc1MDAwPjsKPiArCQkJCQlo
eXN0ZXJlc2lzID0gPDIwMDA+Owo+ICsJCQkJCXR5cGUgPSAicGFzc2l2ZSI7Cj4gKwkJCQl9Owo+
ICsKPiArCQkJCWNwdV9jcml0aWNhbDogdHJpcC1wb2ludEAyIHsKPiArCQkJCQl0ZW1wZXJhdHVy
ZSA9IDwxMDUwMDA+Owo+ICsJCQkJCWh5c3RlcmVzaXMgPSA8MTAwMD47Cj4gKwkJCQkJdHlwZSA9
ICJjcml0aWNhbCI7Cj4gKwkJCQl9Owo+ICsJCQl9OwoKW1NldmVyaXR5OiBMb3ddCldpbGwgdGhl
IEAwL0AxL0AyIHVuaXQgYWRkcmVzc2VzIG9uIHRoZXNlIHRyaXAtcG9pbnQgbm9kZXMgdHJpZ2dl
ciBkdGMKdW5pdF9hZGRyZXNzX3ZzX3JlZyB3YXJuaW5ncyB3aXRoIFc9MSBhbmQgZHRic19jaGVj
az8KClRoZSB0cmlwIG5vZGVzIGhhdmUgbm8gcmVnIHByb3BlcnR5LCBhbmQgdGhlcm1hbC16b25l
cy55YW1sIGRpc2FsbG93cyByZWcKb24gdHJpcHMgY2hpbGQgbm9kZXMuICBEcm9wcGluZyB0aGUg
QCBzdWZmaXhlcyAoZm9yIGV4YW1wbGUgdHJpcC1wb2ludDAvMS8yCm9yIGRlc2NyaXB0aXZlIG5h
bWVzIGxpa2UgY3B1LXN3aXRjaC1vbikgYXZvaWRzIHRoZSB3YXJuaW5ncy4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTUtYzMt
dGhlcm1hbC12NS0wLTZmMjQwNTQ2ZTY2NkBhbWxvZ2ljLmNvbT9wYXJ0PTIKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGlu
ZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
