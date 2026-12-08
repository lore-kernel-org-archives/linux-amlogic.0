Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E846D606A32F
	for <linux-amlogic@archiver.kernel.org>; Tue,  8 Dec 2026 07:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S6YjoPBO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoIghSQL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0ViyjaFKoyC2ibVViTQpV0JebrlU8iQBSR6hA1yLfxU=; b=S6YjoPBO+GXUyNEXbiORFjAroJ
	dFr9FMjKyfhUtTpTmA8624UDLcBukMgzypOI2TseeLUU1Gu6D0TcC7Cw3uFARNKp0nyrcZ7o+OLHh
	IdebCn70TlQjhMYqfiVPE7HJamd+kArolW/PglP4nS5ksPaSGKeYOh18pAPjZ0cjwXLWMs/Xe9wns
	BbMUgmsVXpanfH629+ATMo7oWqXnzwJ1k8etV7n0gWZTljMqlP1x7tV4kGcF8OOs0BAPbIHnOoWrE
	rNMsdAFAcFcHrOee/5ys07zVLpXVfs+FORqoxF1n7ctaO+xstQgFttcwNRfz1Gtwly9vjBlRa1SLC
	gfu23RIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapD2-00000008MRw-3GyR;
	Tue, 08 Dec 2026 07:01:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapD1-00000008MRY-0aAP
	for linux-amlogic@lists.infradead.org;
	Tue, 08 Dec 2026 07:01:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ABDBA43D06;
	Tue,  8 Dec 2026 07:01:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21F001F0092B;
	Tue,  8 Dec 2026 07:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796713314;
	bh=LHKEoLVZafMc65Z6cVmG+2AYn7UVF2HnF/E/sRR0nfs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eoIghSQL3LL9FYVHljRlmpBBUjApbbPAbD0992SOG3kMwqdL6DZOSxtL2z/nFQ/tg
	 Qarqv3G/Kes3hJIJUjl2HEURRILaK68fx/WEm9qdlXxfkLl/ZPqF566GUnlKO92osx
	 P0zBOryAYvmIO27lbUAWGPISQvgBDqpBq8Xn9jmS5Q02oxAzVNVPHwUsHovO7ZJQgj
	 a43KvTaDmg+4lspKgYBDl5YPbQL6RRSf4DKVNXgw0JIGeMJpP0Y+jNfuR3SjFfFg1o
	 idp9X4T59NKvatBhFvqZYy6R1LtWC5N5Kw7w9wmRa+IJ1JWi7MCTsbOWRO1/qIlm4X
	 BF6n+zrenBBpQ==
Message-ID: <sashiko-outbox-255901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/3] arm64: dts: amlogic: a9: add CAN controller
To: "zelong dong" <zelong.dong@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, "Marc
 Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208064513.857997-4-zelong.dong@amlogic.com>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-4-zelong.dong@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 07:01:53 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
NCBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBhcm02NDogZHRzOiBhbWxv
Z2ljOiBhOTogZmxleGNhbjAgYnJlYWtzIERUQiBidWlsZCB3aXRoIG1pc3NpbmcKICBoZWFkZXJz
L2xhYmVscwotIFtNZWRpdW1dIGFybTY0OiBkdHM6IGFtbG9naWM6IGE5OiBmbGV4Y2FuMCBtYXBz
IGZpbHRlciBjbG9jayB0byBwZXIKICBpbnN0ZWFkIG9mIFBFIGNsb2NrCi0gW01lZGl1bV0gYXJt
NjQ6IGR0czogYW1sb2dpYzogYTk6IENBTjAgcG93ZXIgZG9tYWluIG9mZiBkcm9wcwogIHRvcC1s
ZXZlbCByZWdpc3RlciBzZXR1cAotIFtNZWRpdW1dIGFybTY0OiBkdHM6IGFtbG9naWM6IGE5OiBm
bGV4Y2FuMCBjb25maWd1cmVzIGVkZ2UtdHJpZ2dlcmVkCiAgR0lDIFNQSQotLQoKY29tbWl0IDIz
NzUwNTk5MjI3ZGVmMTEwMjBkYzcyMWZiZWJlYTBjZmQ2MTVkZjIKQXV0aG9yOiBaZWxvbmcgRG9u
ZyA8emVsb25nLmRvbmdAYW1sb2dpYy5jb20+Cgphcm02NDogZHRzOiBhbWxvZ2ljOiBhOTogYWRk
IENBTiBjb250cm9sbGVyCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBGbGV4Q0FOIGNvbnRyb2xsZXIg
bm9kZSBhbmQgQ0FOIHBpbmN0cmwgZ3JvdXBzIHRvCnRoZSBBbWxvZ2ljIEE5IFNvQyBkZXZpY2V0
cmVlLCBhbmQgZW5hYmxlcyB0aGUgY29udHJvbGxlciBvbiB0aGUgQlk0MDEKYm9hcmQuCgo+IGRp
ZmYgLS1naXQgYS9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvYW1sb2dpYy1hOS5kdHNpIGIv
YXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL2FtbG9naWMtYTkuZHRzaQo+IGluZGV4IDkxZjRj
ZjMxOWIwZDguLjdmMjVmNmM4YzZhNjMgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9hcm02NC9ib290L2R0
cy9hbWxvZ2ljL2FtbG9naWMtYTkuZHRzaQo+ICsrKyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1s
b2dpYy9hbWxvZ2ljLWE5LmR0c2kKClsgLi4uIF0KCj4gQEAgLTE5MCw2ICsyMDQsMjMgQEAgY2xr
X21zcjogY2xvY2stbWVhc3VyZUA0ODAwMCB7Cj4gIAkJCQljb21wYXRpYmxlID0gImFtbG9naWMs
YTktY2xrLW1lYXN1cmUiOwo+ICAJCQkJcmVnID0gPDB4MCAweDQ4MDAwIDB4MCAweDFjPjsKPiAg
CQkJfTsKPiArCj4gKwkJCWZsZXhjYW4wOiBjYW5AM2E4MDAwIHsKPiArCQkJCWNvbXBhdGlibGUg
PSAiYW1sb2dpYyxhOS1mbGV4Y2FuIjsKPiArCQkJCXJlZyA9IDwweDAgMHgzYTgwMDAgMHgwIDB4
MzIwMD4sCj4gKwkJCQkgICAgICA8MHgwIDB4M2FiODAwIDB4MCAweDNjPjsKPiArCQkJCWludGVy
cnVwdHMgPSA8R0lDX1NQSSA4MiBJUlFfVFlQRV9FREdFX1JJU0lORz47CgpbU2V2ZXJpdHk6IE1l
ZGl1bV0KU2hvdWxkIHRoaXMgaW50ZXJydXB0IGJlIElSUV9UWVBFX0xFVkVMX0hJR0ggcmF0aGVy
IHRoYW4KSVJRX1RZUEVfRURHRV9SSVNJTkc/CgpmbGV4Y2FuX2lycSgpIGNoZWNrcyBSWCwgVFgs
IGFuZCBlcnJvciBzdGF0dXMgaW4gYSBzaW5nbGUgcGFzcyBhbmQgZXhpdHMKaXRzIFJYIGxvb3Ag
d2hlbiBjYW5fcnhfb2ZmbG9hZF9pcnFfb2ZmbG9hZF90aW1lc3RhbXAoKSByZXR1cm5zIDAuICBX
aXRoIGEKbGV2ZWwtc2Vuc2l0aXZlIElSUSBsaW5lLCBhIGZsYWcgYXJyaXZpbmcgd2hpbGUgYW5v
dGhlciBzb3VyY2UgaG9sZHMgdGhlCmxpbmUgaGlnaCBwcmV2ZW50cyBhIG5ldyByaXNpbmcgZWRn
ZSBhbmQgd2VkZ2VzIENBTiBpbnRlcnJ1cHRzLgoKVGhlIGJpbmRpbmcgZXhhbXBsZSBpbiBjb21t
aXQgImR0LWJpbmRpbmdzOiBuZXQ6IGNhbjogZmxleGNhbjogYWRkIGFtbG9naWMKYTkgc3VwcG9y
dCIgYWxzbyB1c2VzIGVkZ2UtdHJpZ2dlcmVkIGZsYWdzIGFuZCBzaG91bGQgYmUgY2hlY2tlZCBh
cyB3ZWxsLgoKPiArCQkJCWNsb2NrcyA9IDwmY2xrY19wZXJpcGhzIENMS0lEX1NZU19DQU4wPiwK
PiArCQkJCQkgPCZjbGtjX3BlcmlwaHMgQ0xLSURfQ0FOMF9QRT4sCj4gKwkJCQkJIDwmY2xrY19w
ZXJpcGhzIENMS0lEX0NBTjBfRklMVEVSPjsKPiArCQkJCWNsb2NrLW5hbWVzID0gImNvcmUiLCAi
aXBnIiwgInBlciI7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9lcyB0aGlzIGJpbmQgQ0xLSURfQ0FO
MF9GSUxURVIgdG8gInBlciIgaW5zdGVhZCBvZiBDTEtJRF9DQU4wX1BFPwoKZmxleGNhbl9wcm9i
ZSgpIGRlcml2ZXMgcHJpdi0+Y2FuLmNsb2NrLmZyZXEgZnJvbSB0aGUgInBlciIgY2xvY2ssIHNv
CnRoaXMgdXNlcyB0aGUgZ2xpdGNoIGZpbHRlciBjbG9jayByYXRlIGZvciBDQU4gYml0IHRpbWlu
ZyBpbnN0ZWFkIG9mIHRoZQpQcm90b2NvbCBFbmdpbmUgY2xvY2suICBCb3RoIGFyZSBhc3NpZ25l
ZCA4MCBNSHogaGVyZSwgYnV0IGFueSBib2FyZAp0aGF0IHJ1bnMgdGhlbSBhdCBkaWZmZXJlbnQg
cmF0ZXMgd2lsbCBjb21wdXRlIHdyb25nIGJpdCB0aW1pbmcuCgo+ICsJCQkJYXNzaWduZWQtY2xv
Y2tzID0gPCZjbGtjX3BlcmlwaHMgQ0xLSURfQ0FOMF9QRT4sCj4gKwkJCQkJCSAgPCZjbGtjX3Bl
cmlwaHMgQ0xLSURfQ0FOMF9GSUxURVI+Owo+ICsJCQkJYXNzaWduZWQtY2xvY2stcmF0ZXMgPSA8
ODAwMDAwMDA+ICwgPDgwMDAwMDAwPjsKPiArCQkJCWZzbCxjbGstc291cmNlID0gL2JpdHMvIDgg
PDA+Owo+ICsJCQkJcG93ZXItZG9tYWlucyA9IDwmcHdyYyBQV1JDX0E5X0NBTjBfSUQ+OwoKW1Nl
dmVyaXR5OiBIaWdoXQpEb2VzIHRoaXMgYnJlYWsgdGhlIGFtbG9naWMtYTktYTMxMXkzLWJ5NDAx
LmR0YiBidWlsZD8KCmFtbG9naWMtYTkuZHRzaSBkb2VzIG5vdCBpbmNsdWRlCmR0LWJpbmRpbmdz
L2Nsb2NrL2FtbG9naWMsYTktcGVyaXBoZXJhbHMtY2xrYy5oIG9yCmR0LWJpbmRpbmdzL3Bvd2Vy
L2FtbG9naWMsYTktcHdyYy5oLCBsZWF2aW5nIENMS0lEX1NZU19DQU4wLApDTEtJRF9DQU4wX1BF
LCBDTEtJRF9DQU4wX0ZJTFRFUiwgYW5kIFBXUkNfQTlfQ0FOMF9JRCB1bmV4cGFuZGVkLgoKSW4g
YWRkaXRpb24sIG5laXRoZXIgJmNsa2NfcGVyaXBocyBub3IgJnB3cmMgaXMgZGVmaW5lZCBpbgph
bWxvZ2ljLWE5LmR0c2kgb3IgYW1sb2dpYy1hOS1hMzExeTMtYnk0MDEuZHRzLCBzbyBkdGMgZmFp
bHMgd2l0aAp1bnJlc29sdmVkIHBoYW5kbGUgcmVmZXJlbmNlcyB1bmRlciBDT05GSUdfQVJDSF9N
RVNPTi4KCltTZXZlcml0eTogTWVkaXVtXQpDYW4gcG93ZXJpbmcgb2ZmIFBXUkNfQTlfQ0FOMF9J
RCBkcm9wIHRoZSB0b3AtbGV2ZWwgQ0FOMCByZWdpc3RlciBzZXR1cD8KCkE5X0NBTjAgaW4gbWVz
b24tc2VjdXJlLXB3cmMuYyBkb2VzIG5vdCBzZXQgR0VOUERfRkxBR19BTFdBWVNfT04sIHNvCmdl
bnBkIHBvd2VycyB0aGUgZG9tYWluIG9mZiB3aGVuIHJlZ2lzdGVyX2ZsZXhjYW5kZXYoKSBjYWxs
cwpwbV9ydW50aW1lX3B1dCgpIGF0IHRoZSBlbmQgb2YgcHJvYmUuCgpmbGV4Y2FuX3RvcF9sZXZl
bF9pbml0KCkgaXMgb25seSBjYWxsZWQgb25jZSBkdXJpbmcgcHJvYmUsIGFuZCBuZWl0aGVyCmZs
ZXhjYW5fcnVudGltZV9yZXN1bWUoKSBub3IgZmxleGNhbl9jaGlwX3N0YXJ0KCkgY2FsbHMgaXQg
YWdhaW4uICBJZgp0aGUgMHgzYWI4MDAgdG9wLWxldmVsIHJlZ2lzdGVyIGJsb2NrIGxvc2VzIHN0
YXRlIG9uIHBvd2VyLW9mZiwgdGhlCnRpbWVzdGFtcCBhbmQgZ2xpdGNoLWZpbHRlciBzZXR1cCBp
cyBsb3N0IGJlZm9yZSB0aGUgaW50ZXJmYWNlIG9wZW5zLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3
IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwODA2NDUxMy44NTc5OTct
MS16ZWxvbmcuZG9uZ0BhbWxvZ2ljLmNvbT9wYXJ0PTMKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4
LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
