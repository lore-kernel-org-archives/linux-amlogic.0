Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A5EC606A322
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 21:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gtAuJGtp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nlsi0g9v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FLBK8Km+SKY6g1Ss3+sX693CGuKv1dVfkmRpPnzFXVI=; b=gtAuJGtpiK6Z22sDH5VTTO9j9k
	GBBIVv/JK45VoUYTM04Fuo8AdUAPm+z1Hq65C8BXnLGxiLeajRglXLfK/nIpmdvFPHycbCncpxUgE
	wZ6u0mN8OCsLP8rF5MlsvNWv+n+8qk68SlNHOC/4wJhsGG8JybwSER7c9aBJ+Uji63a/GtE9HcR6i
	dMZKsL39uEeoCcyY7NFC6B4HzyfdjGGn/Za+f4RcS1j3tG3u9oOfvleU/GdGiYp1QMidNgFWTZS66
	nSRTJV9D1Sclbptpe6Fn2bIkp0dGp6TU/+Li0oIT6eNJdbc1B9jN4jzFsFh/TVQwssja+sf5PYGd9
	q/VSk3Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEkt-0000000G3CH-3HfZ;
	Thu, 03 Dec 2026 21:54:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEkt-0000000G3Bn-1xx6
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 21:54:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E165E4530B;
	Thu,  3 Dec 2026 21:54:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB8241F0092B;
	Thu,  3 Dec 2026 21:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796334858;
	bh=WGYPNPkZUGc7fB1rZL3s7vT+kSCaUB5JJFoGtkLYB2I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nlsi0g9vJrQuB6NDqRtKlpKjaDgZ2PfTryB60vTlQuZnLW5esbLxyIL3EYe4W1DiH
	 b5L3j2OeNsJcmSxR2C4l0PSIZWetaf2lrCJfl5fSxSL+6NvOnPy7BB36SrPOV1/NPa
	 t2Q1xcIOlRDmlUifdBbUukbXnbaKgD2HBItzNBGV1gQGaMT9EBrPRWKOKwWAtBuO8l
	 ustd3go2ALDndfVeC0HJIKsf2zHtN3Ws5SmybNPgBjNLSn2sNYyp4lHOd5k1vxxpan
	 cvQjCOHJFFxX3ob8TPma0XG5ioddOFs0qGXyXH24/SNYFn98ttWZVKSe/dgrN3gnus
	 sVIfLNHD197OA==
Message-ID: <sashiko-outbox-248712@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pmdomain: amlogic: meson-ee-pwrc: Power up all SM1 NNA
 memory
To: "Daniel Drake" <ddrake@baylibre.com>
Cc: linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261203-vim3l-npu-pmdomain-v1-1-a84e7b2c567e@baylibre.com>
References: <20261203-vim3l-npu-pmdomain-v1-1-a84e7b2c567e@baylibre.com>
Date: Thu, 03 Dec 2026 21:54:18 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcG1kb21haW46IGFtbG9naWM6
IG1pc3NpbmcgRml4ZXMgdHJhaWxlciByZWZlcmVuY2luZyBjb21taXQKICBlZWYzYzJiYTBhNDIK
LS0KCmNvbW1pdCBmZDk4MjExZTUzZDc2NGVlZDU3YjdhNThmZTVkYjA4YWRmMDA1ZGY1CkF1dGhv
cjogRGFuaWVsIERyYWtlIDxkZHJha2VAYmF5bGlicmUuY29tPgoKPiBwbWRvbWFpbjogYW1sb2dp
YzogbWVzb24tZWUtcHdyYzogUG93ZXIgdXAgYWxsIFNNMSBOTkEgbWVtb3J5Cj4KPiBXaXRoIG9u
bHkgdGhlIGxvd2VyIDggYml0cyBvZiB0aGUgSEhJX05BTk9RX01FTV9QRCByZWdpc3RlcnMgYmVp
bmcgdXNlZAo+IHRvIGNvbnRyb2wgTlBVIFNSQU0gcG93ZXIsIG1vc3Qgb2YgdGhlIFNSQU0gd2Fz
IGxlZnQgcG93ZXJlZCBkb3duLCBhbmQKPiBqb2JzIG9uIHRoZSBOUFUgd291bGQgbmV2ZXIgY29t
cGxldGUuCj4KPiBBc3NpZ24gYWxsIDMyIGJpdHMgaGVyZSwgbWF0Y2hpbmcgdGhlIGtoYWRhcy12
aW1zLTUuMTUueSB2ZW5kb3Iga2VybmVsLAo+IGFuZCBhbHNvIG1hdGNoaW5nIEcxMkEgc2luY2Ug
Y29tbWl0IGIxMzEzMjliOWJmYiAoInBtZG9tYWluOiBhbWxvZ2ljOgo+IEZpeCBtYXNrIGZvciB0
aGUgc2Vjb25kIE5OQSBtZW0gUEQgZG9tYWluIikuIE5QVSBqb2JzIG9uIHRoZSBLaGFkYXMKPiBW
SU0zTCBjYW4gbm93IHJ1biB0byBjb21wbGV0aW9uLgo+Cj4gTGluazogaHR0cHM6Ly9naXRodWIu
Y29tL2toYWRhcy9saW51eC9jb21taXQvMjY4ODBmODkzMmY1YTAzZmNlNTQ4MWRkZGEyOWIyZWM3
ZWY0NWMxZAo+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBEcmFrZSA8ZGRyYWtlQGJheWxpYnJlLmNv
bT4KCltTZXZlcml0eTogTG93XQpUaGlzIGZpeGVzIHRoZSAweGZmIHJlZ2lzdGVyIG1hc2tzIGlu
IHNtMV9wd3JjX21lbV9ubmEgb3JpZ2luYWxseQppbnRyb2R1Y2VkIHdpdGggU00xIHN1cHBvcnQu
ICBTaG91bGQgdGhpcyBpbmNsdWRlOgoKICBGaXhlczogZWVmM2MyYmEwYTQyICgic29jOiBhbWxv
Z2ljOiBBZGQgc3VwcG9ydCBmb3IgRXZlcnl0aGluZy1FbHNlIHBvd2VyIGRvbWFpbnMgY29udHJv
bGxlciIpCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3Bh
dGNoc2V0LzIwMjYxMjAzLXZpbTNsLW5wdS1wbWRvbWFpbi12MS0xLWE4NGU3YjJjNTY3ZUBiYXls
aWJyZS5jb20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1hbWxvZ2ljCg==
