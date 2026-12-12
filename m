Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C7F606A31A
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 06:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jigr/qn5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNSzLulA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2W8zdLqpqjDohlhQtZrUsi1uG7X38Fg4n9z0QrGIok8=; b=Jigr/qn5rjx/U4ICla4w3iUum5
	o22eESOxJOstBtfkqcC2PVPMmjLU5zYTgDckIjPz6xb+E0FODOAT/cNI0eEBLaBhrb1mczucXa0zZ
	ZMFWxKMD1Pu/glmPYm8wsd2dcEJjJYOrcpXryA3lj8OJJ4lWM6roy/nqtU4wp62seojGhH2kq4AC7
	87UYOWHXXVFvFWOtqJa9afAjKV6Bhj7mymsV+lHppHOitFdrAS1XZG4A5NJK1XHpJ9O0W0Cq/x3G5
	O4c3zWWqT88kplLziq37aO6C1aPxKPOOzqL49z7HXVk1bWwjMGXffUB9jYxIaCwtbYY+N3PBFRCPO
	PKoHlqag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGL3-00000002a5K-3LcG;
	Sat, 12 Dec 2026 06:12:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGL1-00000002a5E-39Vf
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 06:12:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B3B7A43C1B;
	Sat, 12 Dec 2026 06:12:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 674371F01562;
	Sat, 12 Dec 2026 06:12:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797055926;
	bh=QLPLGldPNKNq4pbBTZ9oq24Mwr13wYgDdJl12hmFqJQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WNSzLulAhA7mFYmW+kwYnd32KUWjpNDd0c8mZqfNqLzmSf19peuj/xXX63c+JwHtd
	 6Etc8Gy0sYpT5J8VfLoxI3kuen0gllsE4GmDiSxWsHp8m6Bh7CdWKLO9hzNMIdJdPs
	 lALZS4kqUreN31tDXWfhM81npOTuDgOLWOq6pNaDc07LO50H3Xi2a6lNgCwbO91Con
	 /OHoYOf3eoiQn0jCIT7pazzx/QfroiMaW8UDNLmgRkguXnYn+TKsI0xO3AKi1Yf0r1
	 LYmSzHMHTrQSlpKxBfuR8xO7GlTv9Al4k1dlyHhEv//cbnMcRul+ZiEyZlk5qlnJVA
	 fnfTMIVtF8Dng==
Message-ID: <sashiko-outbox-265114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mmc: meson-mx-sdio: Use raw locking for IRQ context
To: ShanShanZhang <shanshanzhang711@gmail.com>, linux-amlogic@lists.infradead.org
Cc: linux-rt-devel@lists.linux.dev, neil.armstrong@linaro.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261212055706.33695-1-shanshanzhang711@gmail.com>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 06:12:05 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbW1jOiBtZXNvbi1teC1zZGlv
OiBtaXNzaW5nIEZpeGVzIHRyYWlsZXIgZm9yIGNvbW1pdAogIGVkODBhMTNiYjRjNAotLQoKY29t
bWl0IDlhZTY4NmVmNGI1YTkyMGExZDkyNzFmODkzZDk4MWQxNzgzZTNkMjMKQXV0aG9yOiBTaGFu
U2hhblpoYW5nIDxzaGFuc2hhbnpoYW5nNzExQGdtYWlsLmNvbT4KCj4gbW1jOiBtZXNvbi1teC1z
ZGlvOiBVc2UgcmF3IGxvY2tpbmcgZm9yIElSUSBjb250ZXh0Cj4KPiBtZXNvbl9teF9tbWNfaXJx
KCkgaXMgdGhlIHByaW1hcnkgaGFuZGxlciBvZiBhIHRocmVhZGVkIElSUSwgc28gaXQgcnVucwo+
IGluIGhhcmRpcnEgY29udGV4dC4gIEl0IHJlYWRzIHRoZSBJUlEgc3RhdHVzIGFuZCBjb21tYW5k
IHN0YXRlLCByZWFkcwo+IHRoZSBjb21tYW5kIHJlc3BvbnNlIGlmIGEgY29tbWFuZCBoYXMgY29t
cGxldGVkLCBhbmQgYWNrcyB0aGUgcGVuZGluZwo+IGludGVycnVwdHMgdGhyb3VnaCB0aGUgTU1J
TyByZWdtYXAuCj4KPiBPbiBQUkVFTVBUX1JUIHRoZSBkZWZhdWx0IHJlZ21hcCBzcGlubG9ja190
IGlzIHNsZWVwaW5nLCBzbyB0aG9zZQo+IHJlZ2lzdGVyIGFjY2Vzc2VzIGNhbiBzbGVlcCBpbiBo
YXJkaXJxIGNvbnRleHQuICBTZXQgLnVzZV9yYXdfc3BpbmxvY2sKPiBpbiB0aGUgcmVnbWFwIGNv
bmZpZzsgdGhlIE1NSU8gYnVzIHVzZXMgZmFzdCBJL08sIHdoaWNoIG1ha2VzIHJlZ21hcAo+IHNl
bGVjdCB0aGUgcmF3X3NwaW5sb2NrIGltcGxlbWVudGF0aW9uLiAgVGhlIGNyaXRpY2FsIHNlY3Rp
b25zIG9ubHkKPiBwZXJmb3JtIHNob3J0IHJlZ2lzdGVyIGFjY2Vzc2VzLgo+Cj4gaG9zdC0+aXJx
X2xvY2sgc2VyaWFsaXplcyB0aGUgY29tbWFuZCByZWdpc3RlciBzZXF1ZW5jZXMgYmV0d2Vlbgo+
IG1lc29uX214X21tY19zdGFydF9jbWQoKSwgbWVzb25fbXhfbW1jX2lycSgpIGFuZCB0aGUgdGlt
ZW91dCBjYWxsYmFjay4KPiBTaW5jZSB0aGUgaGFyZGlycSBwYXRoIGFsc28gdGFrZXMgaXQsIGNv
bnZlcnQgdGhlIGxvY2sgdG8gYQo+IHJhd19zcGlubG9ja190IGFuZCB1c2UgdGhlIHJhdyBsb2Nr
IHZhcmlhbnRzLiAgQmVoYXZpb3Igb24gbm9uLVJUCj4gYnVpbGRzIGlzIHVuY2hhbmdlZC4KPgo+
IEZpeGVzOiA1OTQ3MmU4YzI5NDMgKCJtbWM6IG1lc29uLW14LXNkaW86IFN3aXRjaCB0byByZWdt
YXAgZm9yIHJlZ2lzdGVyIGFjY2VzcyIpCj4gU2lnbmVkLW9mZi1ieTogU2hhblNoYW5aaGFuZyA8
c2hhbnNoYW56aGFuZzcxMUBnbWFpbC5jb20+CgpbU2V2ZXJpdHk6IExvd10KSW4gYWRkaXRpb24g
dG8gdGhlIHJlZ21hcCBsb2NraW5nIGludHJvZHVjZWQgaW4gNTk0NzJlOGMyOTQzICgibW1jOgpt
ZXNvbi1teC1zZGlvOiBTd2l0Y2ggdG8gcmVnbWFwIGZvciByZWdpc3RlciBhY2Nlc3MiKSwgdGhp
cyBjb21taXQgYWxzbwpjb252ZXJ0cyBob3N0LT5pcnFfbG9jayB0byByYXdfc3BpbmxvY2tfdCB0
byBmaXggdGFraW5nIGEgc2xlZXBpbmcKc3BpbmxvY2sgaW4gaGFyZGlycSBjb250ZXh0IG9uIFBS
RUVNUFRfUlQuCgpXaXRob3V0IGEgRml4ZXMgdGFnIGZvciB0aGUgb3JpZ2luYWwgZHJpdmVyIGNv
bW1pdCwgc3RhYmxlIHRyZWVzCnByZWRhdGluZyB0aGUgcmVnbWFwIGNvbnZlcnNpb24gd2lsbCBu
b3QgYmUgZmxhZ2dlZCBmb3IgdGhlCmhvc3QtPmlycV9sb2NrIGZpeC4gIFNob3VsZCB0aGlzIGFs
c28gaW5jbHVkZToKCiAgRml4ZXM6IGVkODBhMTNiYjRjNCAoIm1tYzogbWVzb24tbXgtc2Rpbzog
QWRkIGEgZHJpdmVyIGZvciB0aGUgQW1sb2dpYyBNZXNvbjggYW5kIE1lc29uOGIgU29DcyIpCgot
LSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIw
MjYxMjEyMDU1NzA2LjMzNjk1LTEtc2hhbnNoYW56aGFuZzcxMUBnbWFpbC5jb20/cGFydD0xCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxv
Z2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
