Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8778A606A32F
	for <linux-amlogic@archiver.kernel.org>; Sat, 19 Dec 2026 09:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hjcwh9oZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1wwXShO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/ZhwP84jFeI4tJMgylGrTlRtrkvUa2f2P+zx7paroUg=; b=hjcwh9oZaSfCHTO5tt2d44PItT
	Jo0EYBKSDnVQ3O1KDniKN4UpwSLLRQPhHp8ADj4DbnquT6zlSsrk+mX22/c+YNAEUwDqRQxpX/eU1
	cpiopCeGjpw1EI7lvgz3JGj3aBg8gkp+EiYjcAXIb23cT14PmJ/39LPuBpO5dF8ymmA59faehDNiK
	5SOJmlKsBNYIJp2QQyxBu6kCJuaI5V3l3e+/lwiqyFugA17JkXt7cFUFpUapPcJa4w2hODAojnwVu
	QFaeTE7yigrnZIBxm0De4Mm+gynFlDQzQWFHmDa5pGNpPXGvv2Sipp2+iajsKCaUsT6FF4h+dWGZ6
	ZmnzbMAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xer1S-00000004YYC-0F9b;
	Sat, 19 Dec 2026 09:46:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xer1P-00000004YXv-3nqQ
	for linux-amlogic@lists.infradead.org;
	Sat, 19 Dec 2026 09:46:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EEB2F60576;
	Sat, 19 Dec 2026 09:46:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 648961F000D9;
	Sat, 19 Dec 2026 09:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797673594;
	bh=nfT9udSJTn0m0JESQAT2AGd+WLYHc9XjgpKXbFWp4Iw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W1wwXShOnc4/0PiQMb4kbewY3ngurgZSJwEQJ/8ynwRj93SeMhciLhrHDzD+aU3XB
	 W7ggFxNvAx0VLGBjf0uCnsNl7uWPwqEO8iUq5zxBwWF/Q08UzpXfDPq1+MR0dD7kL+
	 DJ9/Eu019kn9+436mVx49480opM+dI3ihxoWuPJCQYGwlB8kgyN9d4IDXSgnYj7cxC
	 FT4ZvpyzIEA0KfbL+Uzg0vZU/O4vYsINwP0SRyqpUyCRfRvY5PT/gO/nd+v5+PWnuo
	 /TLA6RlVB6uVWeS2I+jEM2DQANuVvq+/f3pcU6qdWnLgkCUv16hFCvWb1VJ8gr+y1D
	 3HpsBiMsauAKg==
Message-ID: <sashiko-outbox-279289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: soc: amlogic: clk-measure: add the
 bus clock
To: "Lucas Tanure" <tanure@linux.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261219093827.1038690-2-tanure@linux.com>
References: <20261219093827.1038690-1-tanure@linux.com>
 <20261219093827.1038690-2-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 09:46:33 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHQtYmluZGluZ3M6IGFt
bG9naWM6IHJlcXVpcmluZyBjbG9ja3Mgb24gVDcgYnJlYWtzIERUIEFCSQogIGFuZCBjb25zaXN0
ZW5jeQotLQoKY29tbWl0IDJhYmFiNGQ0NTFhZWNiMGIwMWYxMTM5ZTBjODMyYWNjOTNlYWRiNzAK
QXV0aG9yOiBMdWNhcyBUYW51cmUgPHRhbnVyZUBsaW51eC5jb20+CgpkdC1iaW5kaW5nczogc29j
OiBhbWxvZ2ljOiBjbGstbWVhc3VyZTogYWRkIHRoZSBidXMgY2xvY2sKClRoaXMgY29tbWl0IGFk
ZHMgYSBjbG9ja3MgcHJvcGVydHkgZm9yIHRoZSBjbG9jayBtZWFzdXJlciBidXMgY2xvY2sgYW5k
Cm1ha2VzIGl0IHJlcXVpcmVkIGZvciBhbWxvZ2ljLHQ3LWNsay1tZWFzdXJlLgoKPiBkaWZmIC0t
Z2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3NvYy9hbWxvZ2ljL2FtbG9n
aWMsbWVzb24tZ3gtY2xrLW1lYXN1cmUueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9i
aW5kaW5ncy9zb2MvYW1sb2dpYy9hbWxvZ2ljLG1lc29uLWd4LWNsay1tZWFzdXJlLnlhbWwKPiBp
bmRleCAxNjg5M2Y0Mjc1MzI4Li5mYzVkYzUzMTRlNjUwIDEwMDY0NAo+IC0tLSBhL0RvY3VtZW50
YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9zb2MvYW1sb2dpYy9hbWxvZ2ljLG1lc29uLWd4LWNs
ay1tZWFzdXJlLnlhbWwKPiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3Mv
c29jL2FtbG9naWMvYW1sb2dpYyxtZXNvbi1neC1jbGstbWVhc3VyZS55YW1sCj4gQEAgLTM2LDEw
ICszNiwyNCBAQCBwcm9wZXJ0aWVzOgo+ICAgIHJlZzoKPiAgICAgIG1heEl0ZW1zOiAxCj4gIAo+
ICsgIGNsb2NrczoKPiArICAgIGl0ZW1zOgo+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBidXMgY2xv
Y2sgb2YgdGhlIG1lYXN1cmVyIHJlZ2lzdGVycwo+ICsKPiAgcmVxdWlyZWQ6Cj4gICAgLSBjb21w
YXRpYmxlCj4gICAgLSByZWcKPiAgCj4gK2FsbE9mOgo+ICsgIC0gaWY6Cj4gKyAgICAgIHByb3Bl
cnRpZXM6Cj4gKyAgICAgICAgY29tcGF0aWJsZToKPiArICAgICAgICAgIGNvbnRhaW5zOgo+ICsg
ICAgICAgICAgICBjb25zdDogYW1sb2dpYyx0Ny1jbGstbWVhc3VyZQo+ICsgICAgdGhlbjoKPiAr
ICAgICAgcmVxdWlyZWQ6Cj4gKyAgICAgICAgLSBjbG9ja3MKCltTZXZlcml0eTogTWVkaXVtXQpE
b2VzIG1ha2luZyBjbG9ja3MgcmVxdWlyZWQgZm9yIGFtbG9naWMsdDctY2xrLW1lYXN1cmUgYnJl
YWsgRFQgQUJJCmJhY2t3YXJkcyBjb21wYXRpYmlsaXR5PwoKYW1sb2dpYyx0Ny1jbGstbWVhc3Vy
ZSB3YXMgYWRkZWQgaW4gNDU3NDYyODI4ZDA4ICgiZHQtYmluZGluZ3M6IHNvYzoKYW1sb2dpYzog
Y2xrLW1lYXN1cmU6IEFkZCBBMSBhbmQgVDcgY29tcGF0aWJsZSIpIGFuZCB1c2VkIHdpdGhvdXQg
Y2xvY2tzCmluIGFtbG9naWMtdDcuZHRzaSBieSBkMGE5MjAyMGJiODcgKCJhcm02NDogZHRzOiBh
bWxvZ2ljOiB0NzogQWRkIGNsawptZWFzdXJlIHN1cHBvcnQiKS4KClJlcXVpcmluZyBjbG9ja3Mg
cmV0cm9hY3RpdmVseSBpbnZhbGlkYXRlcyBleGlzdGluZyBUNyBEVEJzIGFuZCBtYWtlcwpkdGJz
X2NoZWNrIGZhaWwgYmVmb3JlIHRoZSBmb2xsb3ctdXAgRFRTIHVwZGF0ZS4KClNpbmdsaW5nIG91
dCBUNyBpcyBhbHNvIGluY29uc2lzdGVudCB3aXRoIEMzIChjM19zeXNfbXNyX2NsayksIFM3Cihz
N19zeXNfbXNyKSwgYW5kIEE5IChhOV9zeXNfbXNyKSwgd2hpY2ggZGVmaW5lIHRoZSBzYW1lIGJ1
cyBjbG9jayBnYXRlCndpdGhvdXQgQ0xLX0lHTk9SRV9VTlVTRUQgYW5kIG9taXQgY2xvY2tzIGlu
IHRoZWlyIGR0c2kgbm9kZXMuCgpEcm9wcGluZyB0aGUgYWxsT2YgYmxvY2sgYW5kIGtlZXBpbmcg
Y2xvY2tzIG9wdGlvbmFsIHByZXNlcnZlcyBEVCBBQkkKY29tcGF0aWJpbGl0eSBhbmQgbWF0Y2hl
cyB0aGUgb3RoZXIgU29Dcy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hp
a28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTkwOTM4MjcuMTAzODY5MC0xLXRhbnVyZUBsaW51eC5j
b20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1h
bWxvZ2ljCg==
