Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDA0606A692
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E6GbbIey;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+Lx0Wcw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1JMcTuG3DOqVdP5yo3r8APk9+U3Po1fWtMpkSmM3Yj0=; b=E6GbbIeyX4F/LwkiEpDDRcME06
	1Sgv/OgUnfIkxvGWGWVrjL3NRrxU1ScKzno2Cx3eK976cwPn6GVNS/TnM1kp6lARNuOnyJao5NYa/
	hqj8XYuO+LPE/Vc+1L9YVczuvkTNjvZtFafjfKFEdOLooMQI/VS9URv3CpGewNlRzYFOvwLZr4b+V
	0ngxKKG78tdSxLsvaTeonmIqrQtFPIC0s3MzxCpVbx0huAKXLxoI2slMVBBmS04O7PQg0yhYoAi4o
	wQaNvYkkAn0jqVXdISzS/VSde+oF90uFOI/MzYqOg5KLpIgs0lUv21efQSVpue+5SAXQjS74wd97q
	QcNwEDdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgci-00000004ZIa-1hIN;
	Sun, 13 Dec 2026 10:16:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgcg-00000004ZIP-0CXz;
	Sun, 13 Dec 2026 10:16:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 60358414FB;
	Sun, 13 Dec 2026 10:16:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD7AF1F00936;
	Sun, 13 Dec 2026 10:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797156965;
	bh=vQQTs0i4HN80UudUBHJ+fN2Rl3KLGs1D5gE/hy4UgLo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K+Lx0WcwvoR3u1wkL8A9/Af+WnNg7QVhBwmi3ZBWeojZHHg8KHjYEbLsKZoq/zy8Y
	 t9dQXWVqSLlfH1MtEFQr+wce6DYIQmw7UCyUXnCw6k7GA41NFyNOFgrRGdjsWH6cIZ
	 R++ImHmEaaQI1jrmMUzDTW7EdOG8394s0f89Khdp2wpg8t3zNkwxLPkQdkCtuyVFMK
	 XVCUiPIioxRaRAXPsY/Idjilv5H5LFhYFIschnYgw6GOI4Iaz1/yswEy+zmA6u5apB
	 9BYxd39LPiSqByp4iOSxNqO0JDqEeaAsMUZXP9EMMCwReoIn/H9RB7GMQy4TAGv4vM
	 OprhLiNVOe6Iw==
Message-ID: <sashiko-outbox-266620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 16/22] arm64: dts: amlogic: t7: describe the video
 clocks of the peripheral clock controller
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-17-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-17-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:16:04 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGFybTY0OiBkdHM6IGFt
bG9naWM6IHQ3OiA8MD4gcGxhY2Vob2xkZXJzIHNraXAgaGRtaQogIGZ3X2RldmxpbmsKLSBbTG93
XSBhcm02NDogZHRzOiBhbWxvZ2ljOiB0NzogY29tbWl0IGxvZyBtaXNzdGF0ZXMgdW5tYXBwZWQg
Y2xvY2sKICByZWdzCi0tCgpjb21taXQgNzIyZmIzYTYwZjE3NzljMzVhNzBiNmNjYWZmNzMwMmEy
ZmM0ZDllYQpBdXRob3I6IEx1Y2FzIFRhbnVyZSA8dGFudXJlQGxpbnV4LmNvbT4KCmFybTY0OiBk
dHM6IGFtbG9naWM6IHQ3OiBkZXNjcmliZSB0aGUgdmlkZW8gY2xvY2tzIG9mIHRoZSBwZXJpcGhl
cmFsIGNsb2NrIGNvbnRyb2xsZXIKClRoaXMgY29tbWl0IGV4dGVuZHMgdGhlIHJlZ2lzdGVyIHdp
bmRvdyBvZiB0aGUgVDcgcGVyaXBoZXJhbCBjbG9jawpjb250cm9sbGVyIHRvIDB4MjA4IGJ5dGVz
IGFuZCBhZGRzIHRoZSBIRE1JIFBMTCBpbnB1dCBjbG9jayBhbG9uZyB3aXRoCnBsYWNlaG9sZGVy
cyBmb3Igb3B0aW9uYWwgY2xvY2sgaW5wdXRzLgoKPiBUaGUgcGVyaXBoZXJhbCBjbG9jayBjb250
cm9sbGVyIG5vZGUgbWFwcyBvbmx5IHBhcnQgb2YgdGhlIGNvbnRyb2xsZXIKPiByZWdpc3RlcnMs
IGFuZCBpdCBkb2VzIG5vdCBoYXZlIHRoZSBIRE1JIFBMTCBhcyBhbiBpbnB1dC4gVGhlIHZpZGVv
Cj4gY2xvY2sgdHJlZSwgdGhlIFZQVSBjbG9ja3MgYW5kIHRoZSBIRE1JIHRyYW5zbWl0dGVyIGNs
b2NrcyBhcmUgb3V0c2lkZQo+IHRoYXQgcmFuZ2UsIHNvIHRoZSBjbG9jayBkcml2ZXIgY2Fubm90
IHByb3ZpZGUgdGhlbSB0byB0aGUgZGlzcGxheS4KCltTZXZlcml0eTogTG93XQpJcyB0aGlzIGFj
Y3VyYXRlIGFib3V0IHdoaWNoIHJlZ2lzdGVycyB3ZXJlIG91dHNpZGUgdGhlIHByZXZpb3VzIDB4
MWM4CnJhbmdlPwoKSW4gZHJpdmVycy9jbGsvbWVzb24vdDctcGVyaXBoZXJhbHMuYywgdGhlIFZQ
VSAoVlBVX0NMS19DVFJMLApWQVBCQ0xLX0NUUkwpLCBIRE1JIHRyYW5zbWl0dGVyIChFTkMwX0hE
TUlfQ0xLX0NUUkwgdGhyb3VnaApIVFhfQ0xLX0NUUkwxKSwgYW5kIFZJRF9DTEswXyogcmVnaXN0
ZXJzIGFsbCBzaXQgYmV0d2VlbiAweGMwIGFuZCAweDEyMC4KT25seSBIRE1JX1ZJRF9QTExfQ0xL
X0RJViBhdCAweDIwNCB3YXMgb3V0c2lkZSAweDFjOC4KCj4gZGlmZiAtLWdpdCBhL2FyY2gvYXJt
NjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxvZ2ljLXQ3LmR0c2kgYi9hcmNoL2FybTY0L2Jvb3QvZHRz
L2FtbG9naWMvYW1sb2dpYy10Ny5kdHNpCj4gaW5kZXggYWFjZGQwZGIxY2EyMC4uYmRjNTE5YTQ5
YWEyMiAxMDA2NDQKPiAtLS0gYS9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvYW1sb2dpYy10
Ny5kdHNpCj4gKysrIGIvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL2FtbG9naWMtdDcuZHRz
aQoKWyAuLi4gXQoKPiBAQCAtMjg0LDcgKzI4NCwxMSBAQCBjbGtjX3BlcmlwaHM6IGNsb2NrLWNv
bnRyb2xsZXJAMCB7Cj4gIAkJCQkJIDwmZ3AxIENMS0lEX0dQMV9QTEw+LAo+ICAJCQkJCSA8Jm1w
bGwgQ0xLSURfTVBMTDE+LAo+ICAJCQkJCSA8Jm1wbGwgQ0xLSURfTVBMTDI+LAo+IC0JCQkJCSA8
Jm1wbGwgQ0xLSURfTVBMTDM+Owo+ICsJCQkJCSA8Jm1wbGwgQ0xLSURfTVBMTDM+LAo+ICsJCQkJ
CSA8MD4sCj4gKwkJCQkJIDwwPiwKPiArCQkJCQkgPDA+LAo+ICsJCQkJCSA8JmhkbWkgQ0xLSURf
SERNSV9QTEw+OwoKW1NldmVyaXR5OiBNZWRpdW1dCkRvIHRoZSB0aHJlZSA8MD4gcGxhY2Vob2xk
ZXJzIHByZXZlbnQgZndfZGV2bGluayBmcm9tIGNyZWF0aW5nIGEgc3VwcGxpZXIKbGluayBmcm9t
IGhkbWkgdG8gY2xrY19wZXJpcGhzPwoKV2hlbiBvZl9saW5rX3Byb3BlcnR5KCkgc2NhbnMgdGhl
IGNsb2NrcyBwcm9wZXJ0eSB2aWEgcGFyc2VfY2xvY2tzKCkgLT4KcGFyc2VfbWFwX3Byb3AoKSAt
PiBfX29mX3BhcnNlX3BoYW5kbGVfd2l0aF9hcmdzKCksIHRoZSBmaXJzdCA8MD4gZW50cnkKcmV0
dXJucyAtRU5PRU5ULCB3aGljaCBwYXJzZV9tYXBfcHJvcCgpIHR1cm5zIGludG8gTlVMTCBhbmQg
ZW5kcyB0aGUKbG9vcCBiZWZvcmUgcmVhY2hpbmcgPCZoZG1pIENMS0lEX0hETUlfUExMPi4KCkJl
Y2F1c2UgaGRtaSAoY2xvY2stY29udHJvbGxlckA4MWMwKSBhcHBlYXJzIGFmdGVyIGNsa2NfcGVy
aXBocyBhbmQgaXRzCm90aGVyIHN1cHBsaWVycyBpbiBhcGI0LCBjbGtjX3BlcmlwaHMgY2FuIHBy
b2JlIGJlZm9yZSBoZG1pIGJpbmRzLCBhbmQKc3VzcGVuZC9yZXN1bWUsIHNodXRkb3duLCBhbmQg
dW5iaW5kIG9yZGVyaW5nIGJldHdlZW4gaGRtaSBhbmQKY2xrY19wZXJpcGhzIHdpbGwgbm90IGJl
IGVuZm9yY2VkLgoKTW92aW5nIGhkbWlfcGxsIGJlZm9yZSB0aGUgb3B0aW9uYWwgY2xvY2tzIG9y
IHRlYWNoaW5nCmRyaXZlcnMvb2YvcHJvcGVydHkuYyB0byBza2lwIDwwPiBwaGFuZGxlIGVudHJp
ZXMgd291bGQgYXZvaWQgdGhpcy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nh
c2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTMxMDA0MjEuOTA3Nzk5LTEtdGFudXJlQGxpbnV4
LmNvbT9wYXJ0PTE2CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1hbWxvZ2ljCg==
