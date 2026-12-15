Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17AD606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 22:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cbRrO4fY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KewIAavR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BlSd1/KU9RQ7UAfXn004zjDctcntSCuRIecsj/ytt9s=; b=cbRrO4fY0crtnlE4gd0GQ3DnQU
	nHuDFu5evgnW4fNW3FSByJbN9ne7M83UqV7PD43P+e0jGR9VfwHF1v4AANK3KcEsH3PIgPoqpOmiW
	HolpCqlezNwzwDnJZAmnTW1y2IkrrZ6ruFq8LbIglGA7XFQVG2fzUCCPch4IRpNTouVdYp1z07VDz
	emqwv80Hs6XKWg3+k6VWQyuaGuwwv9CpCXcN2MoMr10RTgOq1wqUC8BMHwit9R+47n1+zcSFPPfiI
	fiQCJjENsxVhRbR77ODjCTtr+kPoRTbV0PLhDYJvFRiXHSBxjkDuB8p8n2q19jPmx3ZRouMy6H7OG
	0wuPyPJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbOI-0000000Blmq-1zYV;
	Tue, 15 Dec 2026 22:53:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbOF-0000000Blmj-3Lgx
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 22:53:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8DFB24174A;
	Tue, 15 Dec 2026 22:52:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31F801F00936;
	Tue, 15 Dec 2026 22:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375179;
	bh=umBUJAf+hewYeeFjnOXxZ8W4vqtUUgIQSW7Tu83hJFo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KewIAavRmY9BRvZVK/scnK9883sO/NDtWQLvAIDYGFOW7m309OvZaQ3AbgCmwrxND
	 SXPKd957fMKFJNeQQzjU9fa9V8bop544nMLVAMTPOl2gTyyRoyoy099ONbQPviMW2+
	 vpYBV6LR6XI/fw1YsPrMJGhV4djZIzFyu4yzHDq9aBH6aVl5tQvuKj2ZDwxDvgf4Dc
	 tvb3hrFQZ6QpRG5iNuhUZPNMuX4A9UD3ih09J1G6r+XOIPdbnCE4WbOfP70dDntHAH
	 Azf5cYhJpZlBiYkChQulrQCn6kh1osn112aCVLIZtMHUjtFwfFjNjQAQZfrEuWpmYa
	 2iVFy81xDrvBg==
Message-ID: <sashiko-outbox-271552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] mmc: meson-gx: run HS400 at 200 MHz on the T7
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261215224031.292008-5-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
 <20261215224031.292008-5-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 22:52:58 +0000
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG1tYzogbWVzb25fbW1j
X2Nsa19zZXQoKSBiYWlsLW91dCBza2lwcyBjbGtpbjAgdXBkYXRlIG9uCiAgaHM0MDAgdG9nZ2xl
Ci0gW01lZGl1bV0gbW1jOiBtZXNvbi1neCBsZWF2ZXMgY2xraW4wIGF0IDgwMCBNSHogb24gcG93
ZXItb2ZmIGFuZAogIGRyaXZlciByZW1vdmUKLS0KCmNvbW1pdCBiNzA3NDM4NDRlYWY3YTMwNzhh
NjY5ZDVmZDlmYjQwYTJiMzQzMWE3CkF1dGhvcjogTHVjYXMgVGFudXJlIDx0YW51cmVAbGludXgu
Y29tPgoKbW1jOiBtZXNvbi1neDogcnVuIEhTNDAwIGF0IDIwMCBNSHogb24gdGhlIFQ3CgpUaGlz
IGNvbW1pdCBzYXZlcyB0aGUgaW5pdGlhbCByYXRlIG9mIGNsa2luMCBkdXJpbmcgcHJvYmUgYW5k
IHN3aXRjaGVzCmNsa2luMCB0byA4MDAgTUh6IHdoZW4gSFM0MDAgaXMgYWN0aXZlIG9uIFQ3LCBy
ZXN0b3JpbmcgdGhlIHNhdmVkIHJhdGUgaW4Kb3RoZXIgbW9kZXMgc28gdGhlIGNvbnRyb2xsZXIg
Y2FuIHJlYWNoIGEgMjAwIE1IeiBIUzQwMCBidXMgY2xvY2suCgo+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL21tYy9ob3N0L21lc29uLWd4LW1tYy5jIGIvZHJpdmVycy9tbWMvaG9zdC9tZXNvbi1neC1t
bWMuYwo+IGluZGV4IGEwNjU1ZTA0ZTAyOGUuLmJjY2M4NGZiZGVmNzYgMTAwNjQ0Cj4gLS0tIGEv
ZHJpdmVycy9tbWMvaG9zdC9tZXNvbi1neC1tbWMuYwo+ICsrKyBiL2RyaXZlcnMvbW1jL2hvc3Qv
bWVzb24tZ3gtbW1jLmMKClsgLi4uIF0KCj4gQEAgLTQxMCw2ICs0MTMsMTQgQEAgc3RhdGljIGlu
dCBtZXNvbl9tbWNfY2xrX3NldChzdHJ1Y3QgbWVzb25faG9zdCAqaG9zdCwgdW5zaWduZWQgbG9u
ZyByYXRlLAo+ICAJd3JpdGVsKGNmZywgaG9zdC0+cmVncyArIFNEX0VNTUNfQ0ZHKTsKPiAgCWhv
c3QtPmRkciA9IGRkcjsKPiAgCj4gKwlpZiAoaG9zdC0+ZGF0YS0+aHM0MDBfY2xraW4wX3JhdGUp
IHsKPiArCQlyZXQgPSBjbGtfc2V0X3JhdGUoaG9zdC0+Y2xraW4wLCBob3N0LT5oczQwMCA/Cj4g
KwkJCQkgICBob3N0LT5kYXRhLT5oczQwMF9jbGtpbjBfcmF0ZSA6Cj4gKwkJCQkgICBob3N0LT5j
bGtpbjBfcmF0ZSk7Cj4gKwkJaWYgKHJldCkKPiArCQkJcmV0dXJuIHJldDsKPiArCX0KCltTZXZl
cml0eTogTWVkaXVtXQpDYW4gdGhlIGVhcmx5IGJhaWwtb3V0IGluIG1lc29uX21tY19jbGtfc2V0
KCkgc2tpcCB1cGRhdGluZyBob3N0LT5jbGtpbjAKd2hlbiBob3N0LT5oczQwMCBjaGFuZ2VzPwoK
VGhlIGJhaWwtb3V0IG9ubHkgY2hlY2tzIGhvc3QtPmRkciBhbmQgaG9zdC0+cmVxX3JhdGUuICBE
dXJpbmcgSFM0MDAKcmV0dW5pbmcsIG1tY19oczQwMF90b19oczIwMCgpIGRyb3BzIHRvIDUyIE1I
eiBpbiBIUzQwMCBhbmQgdGhlbiBzd2l0Y2hlcwp0byBNTUNfVElNSU5HX01NQ19ERFI1MiBhdCB0
aGUgc2FtZSByYXRlLCB3aGVyZSBtZXNvbl9tbWNfc2V0X2lvcygpIGNsZWFycwpob3N0LT5oczQw
MCB3aGlsZSBkZHIgc3RheXMgdHJ1ZSBhbmQgcmF0ZSBpcyB1bmNoYW5nZWQuCgpUaGF0IGxlYXZl
cyBob3N0LT5jbGtpbjAgYXQgODAwIE1IeiBkdXJpbmcgdGhlIEREUjUyIGNvbW1hbmRzLCBhbmQg
c3R1Y2sKYXQgODAwIE1IeiBpZiBtbWNfaHM0MDBfdG9faHMyMDAoKSBmYWlscyBiZWZvcmUgc3dp
dGNoaW5nIHRvCk1NQ19USU1JTkdfTU1DX0hTLiAgVHJhY2tpbmcgdGhlIGFwcGxpZWQgaHM0MDAg
c3RhdGUgaW4gdGhlIGJhaWwtb3V0IGNoZWNrCndvdWxkIGF2b2lkIHRoaXMuCgo+ICAJcmV0ID0g
Y2xrX3NldF9yYXRlKGhvc3QtPm1tY19jbGssIHJhdGUpOwo+ICAJaWYgKHJldCkgewo+ICAJCWRl
dl9lcnIoaG9zdC0+ZGV2LCAiVW5hYmxlIHRvIHNldCBjZmdfZGl2X2NsayB0byAlbHUuIHJldD0l
ZFxuIiwKCltTZXZlcml0eTogTWVkaXVtXQpEb2VzIG1lc29uX21tY19jbGtfc2V0KCkgbGVhdmUg
aG9zdC0+Y2xraW4wIGF0IDgwMCBNSHogb24gcG93ZXItb2ZmIGFuZApkcml2ZXIgcmVtb3ZhbD8K
CldoZW4gbW1jX3Bvd2VyX29mZigpIHJ1bnMgKGluY2x1ZGluZyBmcm9tIG1lc29uX21tY19yZW1v
dmUoKSAtPgptbWNfcmVtb3ZlX2hvc3QoKSksIGl0IGNhbGxzIG1lc29uX21tY19jbGtfc2V0KCkg
d2l0aCByYXRlIDAsIHdoaWNoCnJldHVybnMgZWFybHkgYXQgImlmICghcmF0ZSkiIGJlZm9yZSBy
ZXN0b3JpbmcgaG9zdC0+Y2xraW4wX3JhdGUuCgpUaGF0IGtlZXBzIGNsa2luMCBydW5uaW5nIGF0
IDgwMCBNSHogd2hpbGUgcG93ZXJlZCBvZmYsIGFuZCBsZWF2ZXMgaXQgYXQKODAwIE1IeiBhZnRl
ciBtZXNvbl9tbWNfcmVtb3ZlKCksIHdoZXJlIGEgbGF0ZXIgcHJvYmUgd2l0aG91dCBEVAphc3Np
Z25lZC1jbG9ja3MgcmUtYXBwbGllZCB3b3VsZCBzYW1wbGUgODAwIE1IeiBhcyBjbGtpbjBfcmF0
ZSBhbmQgYnJlYWsKNDAwIGtIeiBjYXJkIGluaXRpYWxpemF0aW9uLgoKU2VwYXJhdGVseSwgaWYg
Y2xrX3NldF9yYXRlKGhvc3QtPm1tY19jbGssIHJhdGUpIGZhaWxzIGhlcmUsIHRoZSBlcnJvcgpw
YXRoIHJldHVybnMgd2l0aG91dCByZXN0b3JpbmcgaG9zdC0+Y2xraW4wIHRvIGl0cyBwcmV2aW91
cyByYXRlLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9w
YXRjaHNldC8yMDI2MTIxNTIyNDAzMS4yOTIwMDgtMS10YW51cmVAbGludXguY29tP3BhcnQ9NAoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1s
b2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
