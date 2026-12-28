Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B7B606A683
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 12:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T4GcEg81;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6DBVaMU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zaCoz8+bUjMMhlszjOAYQBRaqVxkqIuyYK5cnSTOCpc=; b=T4GcEg81tqqarMdi1Di96UIZjf
	GE//fi3FSszetvJHyduFfWZkhnQl4m+kDAlQImJXAlt5ATXYVBjRD3XbixCd75MCTMsvK2EFatzjx
	YKasdeGL3tSqL6jT/J+rkqNZX7/+0GPvDg5N2o2rdJx55a48Aa/u+vzwc+h604AW5OGQJcRF6mGSc
	tCVbuUyk73DkC6a2JXTCq/KoofnOAkVdpaO2dx70MWJaXkJEGYt9eMzl/O1RpPINkgWbXKjI2NNYc
	9WKmiSqCpnSG321ZbnXlrDmRxrokdn/JP+2FMEqKU+ZP6ROHRayHb7t0WrQ7qmt2ZuDvk82VNmgi8
	PBCG3QKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9rp-00000002ChI-3En7;
	Mon, 28 Dec 2026 12:30:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9rp-00000002ChA-0vZ8
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 12:30:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AFB54430AC;
	Mon, 28 Dec 2026 12:30:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 701C11F000D9;
	Mon, 28 Dec 2026 12:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798461020;
	bh=jRSmHVga88cA/DiN94aN10F7SnsyS7hnmDHTDYw4E+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R6DBVaMUFYHklxaq1W0x8h+YgM//Xpp49te0V3UtCH+p6NEhZfMVGyc8uzr8aHaFD
	 Gb0e8zxaE9vcSlCFXUQ1pG2lu5J3jF2Qv5G9fJam1oxbQexI3i7LX1cHFYJ+fo1N1S
	 8i233cLSMR7IncqFwHoPqcIk6cotCSDE+iR/ZkSt51kVy44caKKW8J+FXWB2GBRfFl
	 9tkedASWRlO1OgTzH5qRbwYeS8BKi/wZu3OyDcvzGmAxmYjcYHxskCV1GYpgyR9bvI
	 jyCac8toTfT5ff74/HD9p2B75+74pz6PdXbFTLgWeihhz330SUEp67pU4B6DlUss1l
	 Y2xz6Bp3ueo1Q==
Message-ID: <sashiko-outbox-290375@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: amlogic: add Magicsee C400 Plus
To: Josema <jomadeto@gmail.com>, linux-amlogic@lists.infradead.org
Cc: neil.armstrong@linaro.org
In-Reply-To: <20261228122433.895908-3-jomadeto@gmail.com>
References: <20261228122433.895908-1-jomadeto@gmail.com>
 <20261228122433.895908-3-jomadeto@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 12:30:19 +0000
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gYXJtNjQ6IGR0czogcmVkdW5k
YW50IHNkX2VtbWNfYSBvdmVycmlkZSBhbmQgaW5hY2N1cmF0ZSBjb21taXQKICBtZXNzYWdlCi0t
Cgpjb21taXQgMzY1YmVjODc1YmFmMmJhOGUyNmJhZDFjNzJlZTQ1NGE5MWQ0YmIxOQpBdXRob3I6
IEpvc2VtYSA8am9tYWRldG9AZ21haWwuY29tPgoKYXJtNjQ6IGR0czogYW1sb2dpYzogYWRkIE1h
Z2ljc2VlIEM0MDAgUGx1cwoKVGhpcyBjb21taXQgYWRkcyB0aGUgZGV2aWNlIHRyZWUgZm9yIHRo
ZSBNYWdpY3NlZSBDNDAwIFBsdXMgKEFtbG9naWMgUzkxMikKVFYgYm94IGFuZCBhZGRzIGl0IHRv
IHRoZSBBbWxvZ2ljIERUQiBNYWtlZmlsZS4KCj4gZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9v
dC9kdHMvYW1sb2dpYy9tZXNvbi1neG0tbWFnaWNzZWUtYzQwMC1wbHVzLmR0cyBiL2FyY2gvYXJt
NjQvYm9vdC9kdHMvYW1sb2dpYy9tZXNvbi1neG0tbWFnaWNzZWUtYzQwMC1wbHVzLmR0cwo+IG5l
dyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4uMDlkOTc4Y2NiMjkwNQo+
IC0tLSAvZGV2L251bGwKPiArKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24t
Z3htLW1hZ2ljc2VlLWM0MDAtcGx1cy5kdHMKPiBAQCAtMCwwICsxLDQ1IEBACj4gKy8vIFNQRFgt
TGljZW5zZS1JZGVudGlmaWVyOiAoR1BMLTIuMCsgT1IgTUlUKQo+ICsvZHRzLXYxLzsKPiArCj4g
KyNpbmNsdWRlICJtZXNvbi1neG0uZHRzaSIKPiArI2luY2x1ZGUgIm1lc29uLWd4LXAyM3gtcTIw
eC5kdHNpIgoKWyAuLi4gXQoKPiArJnNkX2VtbWNfYSB7Cj4gKwlzdGF0dXMgPSAib2theSI7Cj4g
KwltYXgtZnJlcXVlbmN5ID0gPDUwMDAwMDAwPjsKPiArfTsKCltTZXZlcml0eTogTG93XQpJcyB0
aGlzIHNkX2VtbWNfYSBvdmVycmlkZSBuZWVkZWQ/CgptZXNvbi1neC1wMjN4LXEyMHguZHRzaSBh
bHJlYWR5IHNldHMgc3RhdHVzID0gIm9rYXkiIGFuZCBtYXgtZnJlcXVlbmN5ID0KPDUwMDAwMDAw
PiBvbiBzZF9lbW1jX2EgcmF0aGVyIHRoYW4gMTAwIE1Ieiwgc28gdGhpcyBibG9jayBpcyBhIG5v
LW9wIGFuZApjb250cmFkaWN0cyB0aGUgY29tbWl0IG1lc3NhZ2UuICBVbmxlc3MgYSBkaWZmZXJl
bnQgZnJlcXVlbmN5IHdhcyBpbnRlbmRlZCwKdGhpcyBvdmVycmlkZSBjYW4gYmUgZHJvcHBlZCBh
bmQgdGhlIGNvbW1pdCBtZXNzYWdlIHVwZGF0ZWQuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcg
aHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjI4MTIyNDMzLjg5NTkwOC0xLWpv
bWFkZXRvQGdtYWlsLmNvbT9wYXJ0PTMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LWFtbG9naWMK
