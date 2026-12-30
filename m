Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E38A606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 22:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aS7rbB7l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOhRQAji
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xfnas2q6UA//UavV1PtdxiDM9IZDfdUczrnYI1XAVWI=; b=aS7rbB7lvevpdpo02Sg6T+ssP3
	GKC3Gg5Lo2nGjT6/QfS9qEkcw3Q6Q5ejfc7QwH6AgGbE0Gwyo88CGv/csM4kpWRrfwiSNTKcN+cYH
	fSkVoSKBbTp1etUuVt07PYf6B1h0FT4TIzFrQ/AB6p7b66SITTFe1mk9it4gTuV3D0G3mGze5l82a
	uooGLBMkIdM8pW5FVnApLgzYEY8PwnnOoOkATWLdxMynYgA4MrJuosUg7URG6uSxMIoUy5GbHmkTT
	/WPo1SRAwgeBeahMrvE82QN9S6HWOeutULySHn49ZDv0YpIFq52DenPgxciPCijGj5xXNE7Ut7ER+
	TejciTIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2OW-00000006Yg7-1iv5;
	Wed, 30 Dec 2026 22:43:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2OU-00000006Yfp-1aOa
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 22:43:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2783440F00;
	Wed, 30 Dec 2026 22:43:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D721D1F000DB;
	Wed, 30 Dec 2026 22:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798670622;
	bh=QOw6kxSGA+RIGiSHvdoLpG4tkX91Y3JV1+Uue1XB+ZM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UOhRQAji9eBq+73AP5hBXaVdB9wC50eSSLtcfwl8NtAEs8km2/AovZoPgcuoQo5YL
	 7sC73cKnzs1tI2HQUpni4cZX7iYINalFNzXNKPpxg/pSXKG3kzGhh3ml5KLqayWNd4
	 aIA3+itfr4vzhQNROOl0k75LMrZz5QOnBIjCMtyuZNtnTAmyKUaEuTxfNqUB/MQn0U
	 MJ4ZUzXva/ihttRUfz+JhPtmaX9salkauuM0jmHf7AxQRTg2JTUCaRjkzY0DBz8pYY
	 Ex7PcoNA7NPqSLg9Pz2T+RUNDcQbY0hCpBSzjq3pgah6zXVvloIy6iUdyai6vWEvd1
	 I8kf2alB67bOA==
Message-ID: <sashiko-outbox-293382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/15] clk: report a refused parent switch from
 clk_set_rate()
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-9-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
 <20261230-clk-ccf-range-fixups-v2-9-bfa55375deb0@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 22:43:41 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBfX2Nsa19yZWNh
bGNfcmF0ZXMoKSB6ZXJvZXMgY2FjaGVkIHJhdGVzIG9uIHJ1bnRpbWUgUE0KICBnZXQgZmFpbHVy
ZQotLQoKY29tbWl0IDliNGU5ZDM5Njc0OTI1NzRkNTNlMDJmYzViYjY4ZGQ3MTc4YTRhMjgKQXV0
aG9yOiBKZXJvbWUgQnJ1bmV0IDxqYnJ1bmV0QGJheWxpYnJlLmNvbT4KCmNsazogcmVwb3J0IGEg
cmVmdXNlZCBwYXJlbnQgc3dpdGNoIGZyb20gY2xrX3NldF9yYXRlKCkKClRoaXMgY29tbWl0IHBy
b3BhZ2F0ZXMgZXJyb3JzIGZyb20gY2xrX2NoYW5nZV9yYXRlKCkgd2hlbiBhIHBhcmVudApzd2l0
Y2ggb3IgY2xrX3BtX3J1bnRpbWVfZ2V0KCkgZmFpbHMsIG5vdGlmaWVzIHRoZSBmYWlsZWQgc3Vi
dHJlZSB3aXRoCkFCT1JUX1JBVEVfQ0hBTkdFLCBhbmQgcmVjYWxjdWxhdGVzIGNhY2hlZCByYXRl
cyBmcm9tIHRvcCBvbiBlcnJvci4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvY2xrL2Nsay5jIGIv
ZHJpdmVycy9jbGsvY2xrLmMKPiBpbmRleCA0YTg1NGQwMGU4YzRiLi4yMzcyYjUzOTk1YjE1IDEw
MDY0NAo+IC0tLSBhL2RyaXZlcnMvY2xrL2Nsay5jCj4gKysrIGIvZHJpdmVycy9jbGsvY2xrLmMK
ClsgLi4uIF0KCj4gQEAgLTI2NDgsNyArMjY4NSwxNCBAQCBzdGF0aWMgaW50IGNsa19jb3JlX3Nl
dF9yYXRlX25vbG9jayhzdHJ1Y3QgY2xrX2NvcmUgKmNvcmUsCj4gIAl9Cj4gIAo+ICAJLyogY2hh
bmdlIHRoZSByYXRlcyAqLwo+IC0JY2xrX2NoYW5nZV9yYXRlKHRvcCk7Cj4gKwlyZXQgPSBjbGtf
Y2hhbmdlX3JhdGUodG9wKTsKPiArCj4gKwkvKgo+ICsJICogQSBjbG9jayB0aGF0IHJlZnVzZWQg
dG8gbW92ZSBzaXRzIGJlbG93IGEgcGFyZW50IHRoaXMgY2hhbmdlIG1heQo+ICsJICogaGF2ZSBy
ZXByb2dyYW1tZWQsIHNvIGl0cyByYXRlIGlzIG5vdCB0aGUgb25lIGNhY2hlZCBhbnltb3JlLgo+
ICsJICovCj4gKwlpZiAocmV0KQo+ICsJCV9fY2xrX3JlY2FsY19yYXRlcyh0b3AsIGZhbHNlLCAw
KTsKPiAgCj4gIGVycjoKPiAgCWNsa19wbV9ydW50aW1lX3B1dChjb3JlKTsKCltTZXZlcml0eTog
TWVkaXVtXQpDYW4gdGhpcyBvdmVyd3JpdGUgdmFsaWQgY2FjaGVkIHJhdGVzIHdpdGggMCB3aGVu
IGNsa19wbV9ydW50aW1lX2dldCh0b3ApCmZhaWxzPwoKV2hlbiBDTEtfU0VUX1JBVEVfUEFSRU5U
IHByb3BhZ2F0ZXMgYSByYXRlIGNoYW5nZSB0byBhbiBhbmNlc3RvciB0b3Agb24gYQpkaWZmZXJl
bnQgcnVudGltZS1QTS1tYW5hZ2VkIGRldmljZSB0aGFuIGNvcmUsIGNsa19jb3JlX3NldF9yYXRl
X25vbG9jaygpCm9ubHkgcmVzdW1lcyBjb3JlIGJlZm9yZSBjYWxsaW5nIGNsa19jaGFuZ2VfcmF0
ZSh0b3ApLiAgSWYKY2xrX3BtX3J1bnRpbWVfZ2V0KHRvcCkgZmFpbHMgdGhlcmUsIGNsa19jaGFu
Z2VfcmF0ZSgpIHJldHVybnMgYW4gZXJyb3IKYmVmb3JlIG1vZGlmeWluZyBhbnkgaGFyZHdhcmUu
CgpfX2Nsa19yZWNhbGNfcmF0ZXModG9wLCBmYWxzZSwgMCkgdGhlbiBjYWxscyBjbGtfcmVjYWxj
KHRvcCwgcGFyZW50X3JhdGUpLAp3aGljaCBmYWlscyBjbGtfcG1fcnVudGltZV9nZXQodG9wKSBh
Z2FpbiBhbmQgcmV0dXJucyAwLiAgVGhhdCBvdmVyd3JpdGVzCnRvcC0+cmF0ZSB3aXRoIDAgYW5k
IHByb3BhZ2F0ZXMgMCBIeiBhY3Jvc3MgYWxsIGRlc2NlbmRhbnRzIGluCnRvcC0+Y2hpbGRyZW4s
IHNvIHN1YnNlcXVlbnQgY2xrX2dldF9yYXRlKCkgY2FsbHMgcmV0dXJuIDAgZXZlbiB0aG91Z2gg
dGhlCmhhcmR3YXJlIG5ldmVyIGNoYW5nZWQuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0
cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjMwLWNsay1jY2YtcmFuZ2UtZml4dXBz
LXYyLTAtYmZhNTUzNzVkZWIwQGJheWxpYnJlLmNvbT9wYXJ0PTkKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0
CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
