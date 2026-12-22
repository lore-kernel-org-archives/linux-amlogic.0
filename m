Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303D6606A33E
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 21:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3BfEIkgm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N86op6XU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eIkX0CYEFNrXwt3PkdeA8fumqjx5CKk6OgyCEVrKwIM=; b=3BfEIkgmbJfW9+tBP4Zlex46GF
	hDCbkMlqOMwAgZPzYREVWbtbz+XriVKmA9ismN3NnLVxQ8MicHNbrKAuNIlJbrUwPlb9/UP5x1b9h
	MFsjaotI2xLVBlr9+r+qIEN5Vbss6Np5t9gDSfGsaLryN17w1ojNpO9LTHSHTNilF20HDYW6ZNB2b
	ujsMcLeD62rVkK5FLgHC9ASI2hnXbaiPr3YZ695dzSp5WH/uyn8zOe79zPjbov/B//scRMG8kGlzs
	lYNR0XiGLKV+i3L/jvTQYHAjxKwjQJcrM4Um/TRoqVAoppZ64/SEvpVQNoMiAW9CKLGOPNVZzpv/D
	fVuwKxxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7A5-0000000BazS-0vbH;
	Tue, 22 Dec 2026 21:12:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7A3-0000000BazH-44om
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 21:12:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5483B60123;
	Tue, 22 Dec 2026 21:12:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D55EC1F000DA;
	Tue, 22 Dec 2026 21:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973963;
	bh=cIAp92fd3fXtFPszjOFEGvmQW/mp9bEe1zU8U8V78ls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N86op6XUOtx9tE37qR9neFXz/IJBgwjsR8gfDcOqPmFcm1HyBGktK9CUzV6UJxaRm
	 W6quGwNqxybhGWlQjad4MLYbfGHCH/qaCqha2++u2IXo5KrDkb+uZLohC3+3zmeUlb
	 87Kciuyqt8jYeDMPEZai4vNPNO7BWtZOgB8KE7nUy+s5nEUpg9y9Bu99bGQ2reOjpS
	 WVc/gjBD/+Yxv742jXLWoxbGE1V08oY34stc+i1TAuxt9fD9E9pm93z/PAsFhfYnwB
	 gShV8C8qwpBGRH/RRoRzjZVjauBnNwTQFzkIUBvStL4xQeRP/sdXui1VJLewtFbn0M
	 vXcrgYIXBF/2w==
Message-ID: <sashiko-outbox-285017@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 11/13] clk: meson: g12a: enable rate setting for
 vid_pll_div
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml_pll_clock-v4-11-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
 <20261222-aml_pll_clock-v4-11-ea35e7707803@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 21:12:42 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBtZXNvbjogZzEy
YTogY29tbWl0IG1lc3NhZ2UgY29udHJhZGljdHMgZGlmZiBhbmQgb21pdHMKICB2aWRfcGxsX3Nl
bAotLQoKY29tbWl0IGY5NzUyOWIyNjE4MmE4NmE4MGE3NzFjZGNjYTRhMmExNDdkZjY5YTcKQXV0
aG9yOiBSb25hbGQgQ2xhdmVhdSA8bGludXgta2VybmVsLWRldkBhbGllbC5mcj4KCj4gY2xrOiBt
ZXNvbjogZzEyYTogZW5hYmxlIHJhdGUgc2V0dGluZyBmb3IgdmlkX3BsbF9kaXYKPgo+IE5vdyB0
aGF0IGBtZXNvbl92aWRfcGxsX2Rpdl9vcHNgIHN1cHBvcnRzIHJhdGUgY29uZmlndXJhdGlvbiwg
c3dpdGNoCj4gYGcxMmFfdmlkX3BsbF9kaXZgIGZyb20gcmVhZC1vbmx5IHRvIHJlYWQtd3JpdGUg
Y2xvY2sgb3BlcmF0aW9ucy4KPgo+IEFkZCB0aGUgYHByZXNldGAgYml0ZmllbGQgZGVmaW5pdGlv
biBpbiBgSEhJX1ZJRF9QTExfQ0xLX0RJVmAgYW5kIGRyb3AKPiBgQ0xLX1NFVF9SQVRFX1BBUkVO
VGAgc28gdGhlIHZpZGVvIFBMTCBkaXZpZGVyIGNhbiBhZGp1c3QgaXRzIHJhdGlvCj4gaW5kZXBl
bmRlbnRseSBvZiBpdHMgcGFyZW50IGNsb2NrLgo+Cj4gQWRkIENMS19PUFNfUEFSRU5UX0VOQUJM
RSBhbmQgQ0xLX1NFVF9SQVRFX0dBVEUgdG8gbWFrZSBzdXJlIHZpZF9wbGwgaXMKPiBkaXNhYmxl
ZCBhbmQgaXRzICJoZG1pX3BsbCIgcGFyZW50IGlzIGVuYWJsZWQuCj4KPiBTaWduZWQtb2ZmLWJ5
OiBSb25hbGQgQ2xhdmVhdSA8bGludXgta2VybmVsLWRldkBhbGllbC5mcj4KCltTZXZlcml0eTog
TWVkaXVtXQpEb2VzIHRoZSBjb21taXQgbWVzc2FnZSBtYXRjaCB3aGF0IHRoZSBkaWZmIGNoYW5n
ZXMgaW4gZzEyYV92aWRfcGxsX2RpdiBhbmQKZzEyYV92aWRfcGxsX3NlbD8KClRoZSBtZXNzYWdl
IHNheXMgQ0xLX09QU19QQVJFTlRfRU5BQkxFIGlzIGFkZGVkLCBidXQgZzEyYV92aWRfcGxsX2Rp
diBvbmx5CnNldHMgQ0xLX0dFVF9SQVRFX05PQ0FDSEUgfCBDTEtfU0VUX1JBVEVfR0FURS4KClRo
ZSBwYXRjaCBhbHNvIG1vZGlmaWVzIGcxMmFfdmlkX3BsbF9zZWwgYnkgYWRkaW5nIENMS19NVVhf
Uk9VTkRfQ0xPU0VTVAphbmQgZHJvcHBpbmcgQ0xLX1NFVF9SQVRFX05PX1JFUEFSRU5ULCB3aGlj
aCBsZXRzIGNsa19zZXRfcmF0ZSgpIHJlcGFyZW50CmJldHdlZW4gdmlkX3BsbF9kaXYgYW5kIGhk
bWlfcGxsLCB3aXRob3V0IG1lbnRpb25pbmcgaXQgaW4gdGhlIGNvbW1pdAptZXNzYWdlLgoKLS0g
ClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2
MTIyMi1hbWxfcGxsX2Nsb2NrLXY0LTAtZWEzNWU3NzA3ODAzQGFsaWVsLmZyP3BhcnQ9MTEKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9n
aWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
