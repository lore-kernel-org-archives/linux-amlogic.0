Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C47606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 12:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XyJY7qVa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKZRYlLI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6kv2FjsvF1dlqqLEklH+SfHDf1C4wUKE7aEkibvztnA=; b=XyJY7qVaKmFo9O3cS77yL/r5L6
	8LxM9z1u/MVQCxelgD6r2aNhhZ+tdIdwEkK/oqgjKJjvgHAm3B+4Lc/MnuiUszwjubj0JuVftuA5W
	g6F9wwrNFrWgYs6FuTS8aJ+/X61tTG4DYTRe14s19sWPdXGtjO4xz0voDVb8jxi0+/wo5XW8Gs4W8
	BRo3HQsg6bjvGHec1Tdw7oHDnFceqMKziRJVfWdo9Pdz5cacB5IwFrjLS5cYZXHdgx+R1pOlihxSN
	m9vi6lHY0hu6K48aKej2RiGsV3XcWzBe+BT103Zn1X8R4n2wQ5TTx508F+Lr2Q6Y+ezpAsT8WZijr
	o+IKI2sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xislb-00000005c7X-1znC;
	Wed, 30 Dec 2026 12:26:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisla-00000005c7J-0UlK
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 12:26:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 66C14601DC;
	Wed, 30 Dec 2026 12:26:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9F771F000D9;
	Wed, 30 Dec 2026 12:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798633612;
	bh=fD/gBoLoixtOfOn3Q6gdAsPa7S4c7ccNv2j9jSyRdkg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XKZRYlLIVHel8NCcIgm0jU2/B46WQA2rRSovlE5hrdcMM5LVPraNVei4H6b6CqBI2
	 R+oHbhCo8NcnxT7p+S9LwrC4uRypGk3iUQClDWvNKZ3nzeinyC8okDiXRQDxI5hYSo
	 jeG3UZh+MXYLk2M5NR0SiTm1ViemBIqcLW0MfWqslY8no0KgkyF7dDFMcda+ef3oJe
	 xvG2/KZvX/NKz3TzYQ5VE6G0qXWs5mp56vZhqQlQVRXc7lbTU5BuZ6WsGu81oFvsMS
	 QGaZoEWyz7YxXKLunrw/G99nV8Tsq0fkw2toeEzzSbPnwQ7iJqdoKapa7uIXsgcS3j
	 Q+TZk9Hm9YuIA==
Message-ID: <sashiko-outbox-292788@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v5 08/16] clk: meson: a1: Model the PLL pre-divider
 as a divider clock
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-meson_refactor_n-v5-8-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-8-d2400c9284d9@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 12:26:51 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gY2xrOiBtZXNvbjogYTE6IGNv
bW1pdCBtZXNzYWdlIG9taXRzIGExX2hpZmlfcHJlZGl2IHJlc3RyaWN0aW9uCiAgdG8gZGl2PTEK
LS0KCmNvbW1pdCA3YzRmNzc0MmZjYmY2ZTYzNzRhZGIyYTc4ZTgzNTI0OTlhNTA4YjY0CkF1dGhv
cjogSmlhbiBIdSA8amlhbi5odUBhbWxvZ2ljLmNvbT4KCj4gY2xrOiBtZXNvbjogYTE6IE1vZGVs
IHRoZSBQTEwgcHJlLWRpdmlkZXIgYXMgYSBkaXZpZGVyIGNsb2NrCj4KPiBUaGUgcHJlLWRpdmlk
ZXIgaXMgY3VycmVudGx5IGRlc2NyaWJlZCBieSBhIGRlZGljYXRlZCBuIHBhcmFtZXRlciwKPiBh
bHRob3VnaCBpdCBpcyBhIHBsYWluIGRpdmlkZXIgYmV0d2VlbiB0aGUgaW5wdXQgY2xvY2sgYW5k
IHRoZSBEQ08uCj4KPiBNb2RlbCBpdCBhcyBhIHJlZ3VsYXIgZGl2aWRlciBjbG9jayBhbmQgbWFr
ZSBpdCB0aGUgcGFyZW50IG9mIHRoZSBEQ08uCj4KPiBSZXZpZXdlZC1ieTogSmVyb21lIEJydW5l
dCA8amJydW5ldEBiYXlsaWJyZS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogSmlhbiBIdSA8amlhbi5o
dUBhbWxvZ2ljLmNvbT4KCltTZXZlcml0eTogTG93XQpTaG91bGQgdGhlIGNvbW1pdCBtZXNzYWdl
IG1lbnRpb24gdGhhdCBhMV9oaWZpX3ByZWRpdiBpcyBhbHNvIHJlc3RyaWN0ZWQgdG8KYSBkaXZp
ZGVyIG9mIDE/CgpQcmV2aW91c2x5IGExX2hpZmlfcGxsIGFsbG93ZWQgbiA9IDEuLjMxLCBzbyBh
IDI0IE1IeiBpbnB1dCBjb3VsZCBwcm9kdWNlCmV4YWN0IGludGVnZXIgcmF0ZXMgc3VjaCBhcyAx
MDAwIE1IeiAobiA9IDMsIG0gPSAxMjUpLiAgRm9yY2luZyBkaXYgPSAxIGluCmExX2hpZmlfcGxs
X3ByZWRpdl9kaXZfdGFibGUgc2hpZnRzIG5vbi0yNCBNSHogbXVsdGlwbGVzIG9udG8gdGhlIDE5
LWJpdApmcmFjdGlvbmFsIGRpdmlkZXIgKDk5OTk5OTk4NSBIeiBmb3IgMTAwMCBNSHopIHRvIG1p
bmltaXplIFBMTCBqaXR0ZXIuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNo
aWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjMwLW1lc29uX3JlZmFjdG9yX24tdjUtMC1kMjQwMGM5
Mjg0ZDlAYW1sb2dpYy5jb20/cGFydD04CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2lj
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1hbWxvZ2ljCg==
