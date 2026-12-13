Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F403C606A31D
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 12:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mwVpUTjc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eemqjUo0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NmHTUr0rfbx8i1t/b58bRBNDq4Q0nH5JjDpPop50bvg=; b=mwVpUTjcnRRfeS1TYeCMMRiORS
	WAoM4UpWixCFutL4M82tPSz8p9ygynMahgEdUwBY/i6QF56//sUscVc5gKxi+wlmqSjWr3SnQoXqu
	FYfjsDq4p5m8LRCYUb4jYh1tT8ZJBGBg+xfutoMzO5BzcNpsVsxXkEjL5d09XGNhbjpUXyIT4sBab
	Bl8hqjOhUAGGO7xd/pTFBsVE98UbnXqpnmsy9GtHP+cCeoY6S+H1bZYzKkCF5FGGHjDtrmVnhXmLE
	J9XyLfwvxVKiVRrt46ONFgrJSTo9qBjvDzHH6c3iUoEWxcZpkn8BkIaUW4iUW6stYxxrDUE05OG1H
	53ifniSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcivh-00000004pGB-0f3F;
	Sun, 13 Dec 2026 12:43:53 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcivg-00000004pFz-1bDd
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 12:43:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B9876402AF;
	Sun, 13 Dec 2026 12:43:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69BC91F01562;
	Sun, 13 Dec 2026 12:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797165831;
	bh=SQCpDfOyz1iUaWegsOiJa7ENv16wMlDuFgGcBC1k/tY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eemqjUo0CSpr+SRyyJHyVxvaYlGP3T7ZZ0ZfawVBIwrVyXG7SUn+2s0XTwnty2OHq
	 BrCXPzZnhlTqWc42QSoryBgfiAnzxftDMa1fgObPgcgxn0MlLIykldM5ekti+gF5Uo
	 0Oa+y+aQItAFQmbxvIcK2iiR4qRwZRvVfYmLCchNYSkmc4ICDFebbAE0YfBP9HcKeJ
	 vc5POoRvGU/2O05gJAiku2St5bVJCkfoxSOJPMO9iW9doW+s5Uf5Y8SelQt345Uht8
	 jg38RVVzzTKmFr+2q2aDemcJjN07oPJzcN8OQ7mM9wmS1EDP2L84W/M3WeSYCKCyok
	 0dJp1LYEYXr1A==
Message-ID: <sashiko-outbox-266780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mmc: meson-mx-sdio: Use raw locking for IRQ context
To: ShanShanZhang <shanshanzhang711@gmail.com>, linux-amlogic@lists.infradead.org
Cc: linux-rt-devel@lists.linux.dev, neil.armstrong@linaro.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213123222.218791-1-shanshanzhang711@gmail.com>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com>
 <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
 <20261213123222.218791-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 12:43:50 +0000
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
bWl0IGRjOTE4ODdhNzZmNTRjMDVkZWUxOWExYThkYmY4MWI0ODAwMzBkNDEKQXV0aG9yOiBTaGFu
U2hhblpoYW5nIDxzaGFuc2hhbnpoYW5nNzExQGdtYWlsLmNvbT4KCj4gbW1jOiBtZXNvbi1teC1z
ZGlvOiBVc2UgcmF3IGxvY2tpbmcgZm9yIElSUSBjb250ZXh0Cj4KPiBtZXNvbl9teF9tbWNfaXJx
KCkgaXMgdGhlIHByaW1hcnkgaGFuZGxlciBvZiBhIHRocmVhZGVkIElSUSwgc28gaXQgcnVucwo+
IGluIGhhcmRpcnEgY29udGV4dC4gIEl0IHJlYWRzIHRoZSBJUlEgc3RhdHVzIGFuZCBjb21tYW5k
IHN0YXRlLCByZWFkcyB0aGUKPiBjb21tYW5kIHJlc3BvbnNlIGlmIGEgY29tbWFuZCBoYXMgY29t
cGxldGVkLCBhbmQgYWNrcyB0aGUgcGVuZGluZwo+IGludGVycnVwdHMgdGhyb3VnaCB0aGUgTU1J
TyByZWdtYXAuCj4KPiBPbiBQUkVFTVBUX1JUIHRoZSBkZWZhdWx0IHJlZ21hcCBzcGlubG9ja190
IGlzIHNsZWVwaW5nLCBzbyB0aG9zZSByZWdpc3Rlcgo+IGFjY2Vzc2VzIGNhbiBzbGVlcCBpbiBo
YXJkaXJxIGNvbnRleHQuICBTZXQgLnVzZV9yYXdfc3BpbmxvY2sgaW4gdGhlCj4gcmVnbWFwIGNv
bmZpZzsgdGhlIE1NSU8gYnVzIHVzZXMgZmFzdCBJL08sIHdoaWNoIG1ha2VzIHJlZ21hcCBzZWxl
Y3QgdGhlCj4gcmF3X3NwaW5sb2NrIGltcGxlbWVudGF0aW9uLiAgVGhlIGNyaXRpY2FsIHNlY3Rp
b25zIG9ubHkgcGVyZm9ybSBzaG9ydAo+IHJlZ2lzdGVyIGFjY2Vzc2VzLgo+Cj4gaG9zdC0+aXJx
X2xvY2sgc2VyaWFsaXplcyB0aGUgY29tbWFuZCByZWdpc3RlciBzZXF1ZW5jZXMgYmV0d2Vlbgo+
IG1lc29uX214X21tY19zdGFydF9jbWQoKSwgbWVzb25fbXhfbW1jX2lycSgpIGFuZCB0aGUgdGlt
ZW91dCBjYWxsYmFjay4KPiBTaW5jZSB0aGUgaGFyZGlycSBwYXRoIGFsc28gdGFrZXMgaXQsIGNv
bnZlcnQgdGhlIGxvY2sgdG8gYQo+IHJhd19zcGlubG9ja190IGFuZCB1c2UgdGhlIHJhdyBsb2Nr
IHZhcmlhbnRzLiAgQmVoYXZpb3Igb24gbm9uLVJUIGJ1aWxkcwo+IGlzIHVuY2hhbmdlZC4KPgo+
IFRoZSB0aHJlYWRlZC1vbmx5IHBhdHRlcm4gY2Fubm90IGJlIGNvcGllZCBmcm9tIG1lc29uLW14
LXNkaGMuICBUaGUgU0RIQwo+IHByaW1hcnkgaGFuZGxlciBvbmx5IHJlY29yZHMgZXJyb3IgYml0
cyBiZWZvcmUgd2FraW5nIGl0cyB0aHJlYWQsIHdoaWxlCj4gdGhlIFNESU8gcHJpbWFyeSBoYW5k
bGVyIGNhcHR1cmVzIHRoZSBjb21tYW5kIHJlc3BvbnNlIGFuZCBBQ0tzIElSUVMKPiB1bmRlciBp
cnFfbG9jazsgdGhlIFNESU8gdGhyZWFkIHRoZW4gc3RhcnRzIHRoZSBuZXh0IGNvbW1hbmQgb3Ig
Y29tcGxldGVzCj4gdGhlIHJlcXVlc3QuICBBIHRocmVhZGVkLW9ubHkgY29udmVyc2lvbiB3b3Vs
ZCBtb3ZlIHJlc3BvbnNlIGNhcHR1cmUgYW5kCj4gQUNLIGludG8gdGhlIHRocmVhZCBhbmQgbmVl
ZHMgYWRkaXRpb25hbCBndWFyYW50ZWVzIGZvciBBUkdVIGxpZmV0aW1lLAo+IEFDSyBzZW1hbnRp
Y3MsIHRpbWVvdXQgb3duZXJzaGlwIGFuZCBvcmRlcmluZyBiZWZvcmUgdGhlIG5leHQgU0VORC4g
IEtlZXAKPiB0aGUgY3VycmVudCBzdGF0ZSBtYWNoaW5lIGFuZCBtYWtlIGl0cyBleGlzdGluZyBo
YXJkaXJxIGNvbnRleHQgc2FmZQo+IGluc3RlYWQuCj4KPiBGaXhlczogNTk0NzJlOGMyOTQzICgi
bW1jOiBtZXNvbi1teC1zZGlvOiBTd2l0Y2ggdG8gcmVnbWFwIGZvciByZWdpc3RlciBhY2Nlc3Mi
KQo+IFNpZ25lZC1vZmYtYnk6IFNoYW5TaGFuWmhhbmcgPHNoYW5zaGFuemhhbmc3MTFAZ21haWwu
Y29tPgoKW1NldmVyaXR5OiBMb3ddClRoaXMgcGF0Y2ggYWxzbyBmaXhlcyBob3N0LT5pcnFfbG9j
ayBiZWluZyBhIHNsZWVwaW5nIHNwaW5sb2NrX3QgaW4gdGhlCklSUUZfT05FU0hPVCBoYW5kbGVy
IG1lc29uX214X21tY19pcnEoKSBvbiBQUkVFTVBUX1JULCB3aGljaCBwcmVkYXRlcwo1OTQ3MmU4
YzI5NDMgKCJtbWM6IG1lc29uLW14LXNkaW86IFN3aXRjaCB0byByZWdtYXAgZm9yIHJlZ2lzdGVy
IGFjY2VzcyIpLgpXaXRob3V0IGNpdGluZyB0aGUgb3JpZ2luYWwgY29tbWl0LCBvbGRlciBzdGFi
bGUgdHJlZXMgbWlzcyB0aGlzIGZpeC4KClNob3VsZCB0aGlzIGFsc28gaW5jbHVkZToKCiAgRml4
ZXM6IGVkODBhMTNiYjRjNCAoIm1tYzogbWVzb24tbXgtc2RpbzogQWRkIGEgZHJpdmVyIGZvciB0
aGUgQW1sb2dpYyBNZXNvbjggYW5kIE1lc29uOGIgU29DcyIpCgotLSAKU2FzaGlrbyBBSSByZXZp
ZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjEzMTIzMjIyLjIxODc5
MS0xLXNoYW5zaGFuemhhbmc3MTFAZ21haWwuY29tP3BhcnQ9MQoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QK
bGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
