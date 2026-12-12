Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E45606A31D
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 10:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DGzC+nGe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mE5TezjD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R8yGUDGRmWGumJD2hmr9cb8VXukCyt7y5vZavv4NFWg=; b=DGzC+nGerbQO6Rr139IhmFhrch
	LX74qspm8bMaV9mJvLIjWcLi+rM7E94Fx0sn/tDT06qx09JQg8OYOwkcRwkIzPI28GRxor4NNK5qj
	0OAk9dlABXjF6oJqTcOxqQrx266Uy1Uf4QesI/fip8mKGdFYJwqibTJgvLqBGz6plijKtdqhU3iFR
	UinxW4RBMmEhW11mJJUPatIgQbwCmMnqGgGN4e59LZ+umyD6VQho/0WqbkfIMZ3uOxsWxS/VJ0qWu
	pXUlOwvPsD+FN246Sp83b1J+COZrfUCkocg5lVOMApvTEz4/EHalBN1usioHOQDJQ0yvRrZr6TrUn
	wIk4CGTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKgy-00000002tog-2Qgu;
	Sat, 12 Dec 2026 10:51:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKgx-00000002toX-3iNJ;
	Sat, 12 Dec 2026 10:51:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EF38B61DB0;
	Sat, 12 Dec 2026 10:51:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C6F21F01562;
	Sat, 12 Dec 2026 10:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072662;
	bh=nbV8F5zY1NFpF2SFRca65fqDZ0LA7FT9RQ9Nb9j/GEY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mE5TezjDp3GwFx9qp6S/z8uHMzp3/MihoP8q3nU/kYdDMAFoE5vGHkr5NkmN1TVgI
	 WPuErRYI3GDi8uFxVU1DpTzMbBoYgNFLIDkJ2d6hhLpc04BOtAZBkrdYUjCAki6pS6
	 LaNx3XV6QUkddRQLTv2aEyPFCTSSyqdFgi+LrKUrwUuJEu3OlrLT3x3YjR5MIt+cHf
	 lIuDjna2JnKGzI2S6kMBQtvvmAmtL3hcAyZ9ppDFjQ6Fh7DiQzc8Cf5e+kwSOcglEG
	 /cHIX+/ex4QUeyaB2SF6mpEKGBcaO6QQ6UeIs+D5l5ufKQV22bYMD1fW7rTIE4Ohf1
	 a5fbvEJkAbEVA==
Message-ID: <sashiko-outbox-265434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/9] phy: amlogic: phy-meson-g12a-usb2: add T7
 support
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261212103055.170862-3-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
 <20261212103055.170862-3-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 10:51:01 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBhbWxvZ2ljOiAxIG1z
IHVkZWxheSgpIGJ1c3ktd2FpdCBpbiBzbGVlcGFibGUKICBwaHlfbWVzb25fZzEyYV91c2IyX2lu
aXQoKQotLQoKY29tbWl0IGM1NDliZWM2ZmRlZjEzNjAwMzIxOGQzZDA1ZmUzNzE0MmJhODJkOTQK
QXV0aG9yOiBMdWNhcyBUYW51cmUgPHRhbnVyZUBsaW51eC5jb20+CgpwaHk6IGFtbG9naWM6IHBo
eS1tZXNvbi1nMTJhLXVzYjI6IGFkZCBUNyBzdXBwb3J0CgpUaGlzIGNvbW1pdCBhZGRzIEFtbG9n
aWMgVDcgc3VwcG9ydCB0byB0aGUgTWVzb24gRzEyQSBVU0IyIFBIWSBkcml2ZXIsCmluY2x1ZGlu
ZyBUNy1zcGVjaWZpYyB0dW5pbmcgdmFsdWVzLCBwb3J0IGNvbnRyb2wgcmVnaXN0ZXIgaW5pdGlh
bGl6YXRpb24sCmFuZCBhbiBleHBsaWNpdCBhc3NlcnQvZGVhc3NlcnQgcmVzZXQgc2VxdWVuY2Uu
Cgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9hbWxvZ2ljL3BoeS1tZXNvbi1nMTJhLXVzYjIu
YyBiL2RyaXZlcnMvcGh5L2FtbG9naWMvcGh5LW1lc29uLWcxMmEtdXNiMi5jCj4gaW5kZXggNWZl
OWQ0ODRkMzQ5OS4uZDBlZjc1NDM5NDkzOCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9hbWxv
Z2ljL3BoeS1tZXNvbi1nMTJhLXVzYjIuYwo+ICsrKyBiL2RyaXZlcnMvcGh5L2FtbG9naWMvcGh5
LW1lc29uLWcxMmEtdXNiMi5jCgpbIC4uLiBdCgo+IEBAIC0xNzgsNyArMjEyLDE1IEBAIHN0YXRp
YyBpbnQgcGh5X21lc29uX2cxMmFfdXNiMl9pbml0KHN0cnVjdCBwaHkgKnBoeSkKPiAgCWlmIChy
ZXQpCj4gIAkJcmV0dXJuIHJldDsKPiAgCj4gLQlyZXQgPSByZXNldF9jb250cm9sX3Jlc2V0KHBy
aXYtPnJlc2V0KTsKPiArCWlmIChwcml2LT5zb2NfaWQgPT0gTUVTT05fU09DX1Q3KSB7Cj4gKwkJ
cmV0ID0gcmVzZXRfY29udHJvbF9hc3NlcnQocHJpdi0+cmVzZXQpOwo+ICsJCWlmICghcmV0KSB7
Cj4gKwkJCXVkZWxheShSRVNFVF9DT01QTEVURV9USU1FKTsKPiArCQkJcmV0ID0gcmVzZXRfY29u
dHJvbF9kZWFzc2VydChwcml2LT5yZXNldCk7Cj4gKwkJfQo+ICsJfSBlbHNlIHsKPiArCQlyZXQg
PSByZXNldF9jb250cm9sX3Jlc2V0KHByaXYtPnJlc2V0KTsKPiArCX0KCltTZXZlcml0eTogTG93
XQpTaG91bGQgdGhpcyB1c2UgZnNsZWVwKFJFU0VUX0NPTVBMRVRFX1RJTUUpIG9yIHVzbGVlcF9y
YW5nZSgpIGluc3RlYWQgb2YKdWRlbGF5KCk/CgpwaHlfbWVzb25fZzEyYV91c2IyX2luaXQoKSBy
dW5zIGluIHNsZWVwYWJsZSBjb250ZXh0IChwaHlfaW5pdCgpIGhvbGRzCnBoeS0+bXV0ZXggYW5k
IHBoeV9tZXNvbl90N191c2IyX3BvcnRfaW5pdCgpIGNhbGxzIHVzbGVlcF9yYW5nZSgpKS4KQnVz
eS13YWl0aW5nIGZvciAxMDAwIHVzIGRvdWJsZXMgdGhlIHJlc2V0IHNwaW4gdG8gMiBtcyBwZXIg
UEhZIGFuZCBjYXVzZXMKMSBtcyBzY2hlZHVsaW5nIGxhdGVuY3kgc3Bpa2VzIG9uIG5vbi1wcmVl
bXB0aWJsZSBrZXJuZWxzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlr
by5kZXYvIy9wYXRjaHNldC8yMDI2MTIxMjEwMzA1NS4xNzA4NjItMS10YW51cmVAbGludXguY29t
P3BhcnQ9MgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
bGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1s
b2dpYwo=
