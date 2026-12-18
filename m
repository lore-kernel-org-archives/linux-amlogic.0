Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F56606A32D
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 19:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PgSi8a/G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQI0UniB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/9GKuGVfchr4/zkz2czEx63gq3Dt7cvbTt+uXjbBPZU=; b=PgSi8a/GHj0VesOvCQBxBpQvbS
	WH8YKBiavTlWsboMxrrNL5sbzeuoPNywGNC5xHyktZA//u8uO8Ze3yT13vwqIx/Ys7HlO3uWqWgZh
	SAYYe0CO/4M+csslxNswgNqWi4cVDYIy8GcgEnSDMJp7/FIqNOmKiFk+u2nHYdgrsNwaG+92t7UmK
	SJN+zA65RCi1NVNFXz+1BDQ5WKA6EpUUq911uL6eWcHSN/vE33Z9M7xBeiW1iV+sjCZ83BBLxr76U
	O2mRH6gKi7xjcBAqHvDBwT6Z84fF5unQqx1CmoVMTigChOEG9kpOHf8oCxS+9eS0dbJThbJ0CuhlJ
	6Oo6j6IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedPP-00000003VLZ-2pnT;
	Fri, 18 Dec 2026 19:14:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedPM-00000003VLS-3g2I
	for linux-amlogic@lists.infradead.org;
	Fri, 18 Dec 2026 19:14:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D890642F5C;
	Fri, 18 Dec 2026 19:14:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 978961F000D9;
	Fri, 18 Dec 2026 19:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621263;
	bh=ysEw5Ez+gZUCCXT3/5wXSeQF/RSMEdOX3jWvKGtk9Eo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IQI0UniB/ufYuXqtgp4KaM2K2uW3pKAnbRTDG1bvD8GKafpaOVIPinWHIxZ/bZSiC
	 iIen5bMrQpWdJ1WImrfOw8U4hG3G529MaYwqkYFE7HvzUZ9Fy+5WUfceCDlEPwYDen
	 whAV/XWwL2J92gReUqdafEhre18ogIr2EEuts35tpA8p7aHSSzC7DHNmH/75bBGZS/
	 YHf+/9BoEUWJYxn7eRhm5QVxknFlpQyMDnkD3SY2kcGOES36phzdmJx//gKHSmdVLV
	 v/aLly9RBNq8lohntTlIRPm28OzhNehP+VwMKnapFLIKaLr8BhkdvSAJzQ8KOyak5H
	 zFNy8o6yDZ/ow==
Message-ID: <sashiko-outbox-278488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/9] clk: meson: drop CLK_SET_RATE_PARENT from the
 read-only vid_pll_div
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-8-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-8-3c515a04a7f4@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:14:23 +0000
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gY2xrOiBtZXNvbjogbWlzc2lu
ZyBGaXhlcyB0cmFpbGVycyBmb3IgdmlkX3BsbF9kaXYKICBDTEtfU0VUX1JBVEVfUEFSRU5UIGJ1
ZwotLQoKY29tbWl0IDg5YTQ5NzZlZTYzYTJiM2UxMmNhZjhlY2U1MTRkY2YyNDIzZThmODAKQXV0
aG9yOiBKZXJvbWUgQnJ1bmV0IDxqYnJ1bmV0QGJheWxpYnJlLmNvbT4KCj4gY2xrOiBtZXNvbjog
ZHJvcCBDTEtfU0VUX1JBVEVfUEFSRU5UIGZyb20gdGhlIHJlYWQtb25seSB2aWRfcGxsX2Rpdgo+
Cj4gT24gR1hCQiwgR1hMLCBHMTJBIGFuZCBTNCwgdmlkX3BsbF9kaXYgdXNlcyB0aGUgcmVhZC1v
bmx5IG9wcyBhbmQgaGFzCj4gQ0xLX1NFVF9SQVRFX1BBUkVOVC4gVGhlc2Ugb3BzIGhhdmUgcmVj
YWxjX3JhdGUoKSBhbmQgbm8KPiBkZXRlcm1pbmVfcmF0ZSgpLiBUaGUgZnJhbWV3b3JrIGhhbmRs
ZXMgc3VjaCBhIGNsb2NrIGFzIGEgcGFzcy10aHJvdWdoCj4gY2xvY2sgYW5kIHNlbmRzIHJhdGUg
cmVxdWVzdHMgdG8gaGRtaV9wbGwgd2l0aG91dCBjaGFuZ2UsIGJ1dCB0aGlzIGNsb2NrCj4gZGl2
aWRlcyB0aGUgcmF0ZSBvZiBpdHMgcGFyZW50Lgo+Cj4gUmVtb3ZlIHRoZSBmbGFnLiBBIHJhdGUg
cmVxdWVzdCBubyBsb25nZXIgZ29lcyB0byBoZG1pX3BsbCB0aHJvdWdoIHRoaXMKPiBkaXZpZGVy
Lgo+Cj4gV2hlbiByZWFkLXdyaXRlIG9wcyBhcmUgYWRkZWQgZm9yIHRoaXMgZGl2aWRlciwgdGhl
eSB3aWxsIG5lZWQKPiBkZXRlcm1pbmVfcmF0ZSgpIHRvIHVzZSBDTEtfU0VUX1JBVEVfUEFSRU5U
Lgo+Cj4gU2lnbmVkLW9mZi1ieTogSmVyb21lIEJydW5ldCA8amJydW5ldEBiYXlsaWJyZS5jb20+
CgpbU2V2ZXJpdHk6IExvd10KVGhpcyBsb29rcyBsaWtlIGEgYnVnIGZpeCBmb3IgZm9yd2FyZGlu
ZyB1bnNjYWxlZCByYXRlIHJlcXVlc3RzIHRocm91Z2gKdGhlIHJlYWQtb25seSB2aWRfcGxsX2Rp
diBjbG9ja3MuICBTaG91bGQgdGhpcyBpbmNsdWRlIEZpeGVzIHRhZ3MgZm9yIHRoZQpjb21taXRz
IHRoYXQgaW50cm9kdWNlZCB0aGVtPwoKICBGaXhlczogYTgwODBmMjQ3YmNkICgiY2xrOiBtZXNv
bi1neGJiOiBBZGQgdmlkZW8gY2xvY2tzIikKICBGaXhlczogMDg1YTRlYTkzZDU0ICgiY2xrOiBt
ZXNvbjogZzEyYTogYWRkIHBlcmlwaGVyYWwgY2xvY2sgY29udHJvbGxlciIpCiAgRml4ZXM6IDU3
YjU1Yzc2YWFmMSAoImNsazogbWVzb246IFM0OiBhZGQgc3VwcG9ydCBmb3IgQW1sb2dpYyBTNCBT
b0MgcGVyaXBoZXJhbCBjbG9jayBjb250cm9sbGVyIikKCi0tIApTYXNoaWtvIEFJIHJldmlldyDC
tyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTgtY2xrLWNjZi1yYW5nZS1m
aXh1cHMtdjEtMC0zYzUxNWEwNGE3ZjRAYmF5bGlicmUuY29tP3BhcnQ9OAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5n
IGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
