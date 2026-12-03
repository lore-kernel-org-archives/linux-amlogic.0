Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B68606A322
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 08:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ON+Qvtys;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGttJoWp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W8it6AiFVSoxwk8vDgVHo3PXtW13cyORaF6s5WASbvA=; b=ON+QvtysIMSBQTzKcrK5L468xh
	aMPA+ACTclnSqztMkQjjA6+8DpYQfCdL/5E1GO5wHNHm/VSxQUn02j9gpyVpHR82agqtW16s7c/+j
	BPqqUffawc9eHGgZ46e9AuuQTDb63y7E2B5VD7LgY0JBQXNofj314/a7B/moim74WiHxF8yx99JZy
	vnlh+b92Y45ivpayna7qyWyCVT0UPBLhD/gF+eyMV1rnQQbx1WLoWfTpjB2x1iX5bhYHCnlergwQV
	aQSyG1sP4tBfnJx+WFA+0L5Wnfbw9YP8IdDe43jWNrj5837mNPEsZ66rjxYtQHCvbhCgrLEIvwwDP
	s4MYApRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2aN-0000000DuyI-4AW8;
	Thu, 03 Dec 2026 08:54:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2aM-0000000Duxv-2Bit
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 08:54:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B3AAC61193;
	Thu,  3 Dec 2026 08:54:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AE561F000C1;
	Thu,  3 Dec 2026 08:54:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796288077;
	bh=amtWNvnNmeP34GVlKrUojtO9vc5J95qfbA9Z/DH0s24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PGttJoWp9oumYiXHN3doQDplncpc4JCOv/DP0wXRtVKSQumWnH54jqkd6UT1Ei5xv
	 Rs2Hm6HPPY/ie+0y299udJ78tIUonRcV7EvaAjF2/n9z35cG8VCqL9rEwRl8Ovxc3k
	 VpeFyZIxpykR+u2T1CpxddL2QABVJ4jvYBIq7Ir+K4b7s5I9Z08PhkNr9oeqRkCeRd
	 LfPmhwVaZUhFsLBzhkT/k+qzOtgfmspfWI4xKhyHkOYH1e3sPdql3XC3FjckMrIhvO
	 bP1nPuHxtWhEPayCGLzjQ00OKGIag4ZaUufgytzL9Vj6UpICxg23u6rTfgS4xHHev/
	 n1/BlK7WoukFA==
Message-ID: <sashiko-outbox-247398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/10] nvmem: meson-efuse: Detect short reads and writes
 from Secure Monitor
To: "Lee Jones" <lee@kernel.org>
Cc: linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <320c7649745541c0954f2590db10bd186c3ccd75.1796286324.git.lee@kernel.org>
References: <cover.1796286324.git.lee@kernel.org>
 <320c7649745541c0954f2590db10bd186c3ccd75.1796286324.git.lee@kernel.org>
Date: Thu, 03 Dec 2026 08:54:36 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbnZtZW06IG1lc29uX2Vm
dXNlX3JlYWQoKSBleGVtcHRzIDAgcmV0dXJuIGZyb20gc2hvcnQtcmVhZAogIGRldGVjdGlvbgot
LQoKY29tbWl0IGY5NTRiNGM5NjVkZTI5OWQ3YmE4NDliNjQxMTdjNWY1MjljYjUyMDcKQXV0aG9y
OiBMZWUgSm9uZXMgPGxlZUBrZXJuZWwub3JnPgoKbnZtZW06IG1lc29uLWVmdXNlOiBEZXRlY3Qg
c2hvcnQgcmVhZHMgYW5kIHdyaXRlcyBmcm9tIFNlY3VyZSBNb25pdG9yCgpUaGlzIGNvbW1pdCBj
aGVja3MgdGhlIGJ5dGUgY291bnQgcmV0dXJuZWQgYnkgbWVzb25fc21fY2FsbF9yZWFkKCkgYW5k
Cm1lc29uX3NtX2NhbGxfd3JpdGUoKSBpbiBtZXNvbl9lZnVzZV9yZWFkKCkgYW5kIG1lc29uX2Vm
dXNlX3dyaXRlKCksCnJldHVybmluZyAtRUlPIG9uIHNob3J0IHRyYW5zZmVycyBpbnN0ZWFkIG9m
IHNpbGVudGx5IHJldHVybmluZyAwLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9udm1lbS9tZXNv
bi1lZnVzZS5jIGIvZHJpdmVycy9udm1lbS9tZXNvbi1lZnVzZS5jCj4gaW5kZXggMDI5Y2FkNzBh
MGFmMS4uMDQ4MjA1NzIxOWQyMiAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL252bWVtL21lc29uLWVm
dXNlLmMKPiArKysgYi9kcml2ZXJzL252bWVtL21lc29uLWVmdXNlLmMKPiBAQCAtMjIsOCArMjIs
MTIgQEAgc3RhdGljIGludCBtZXNvbl9lZnVzZV9yZWFkKHZvaWQgKmNvbnRleHQsIHVuc2lnbmVk
IGludCBvZmZzZXQsCj4gIAo+ICAJcmV0ID0gbWVzb25fc21fY2FsbF9yZWFkKGZ3LCAodTggKil2
YWwsIGJ5dGVzLCBTTV9FRlVTRV9SRUFELCBvZmZzZXQsCj4gIAkJCQkgYnl0ZXMsIDAsIDAsIDAp
Owo+ICsJaWYgKHJldCA8IDApCj4gKwkJcmV0dXJuIHJldDsKPiArCWlmIChyZXQgJiYgcmV0ICE9
IGJ5dGVzKQo+ICsJCXJldHVybiAtRUlPOwo+ICAKPiAtCXJldHVybiByZXQgPCAwID8gcmV0IDog
MDsKPiArCXJldHVybiAwOwo+ICB9CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIHRoaXMgY2hl
Y2sgImlmIChyZXQgIT0gYnl0ZXMpIiBkaXJlY3RseSBpbnN0ZWFkIG9mIGV4ZW1wdGluZyByZXQg
PT0gMD8KClNNX0VGVVNFX1JFQUQgcmV0dXJucyB0aGUgYnl0ZSBjb3VudCBvbiBzdWNjZXNzOyB0
aGUgMC1yZXR1cm4gZmFsbGJhY2sgaW4KbWVzb25fc21fY2FsbF9yZWFkKCkgd2FzIGFkZGVkIGJ5
IDdhOWJjMzMwZGY5YiAoImZpcm13YXJlOiBtZXNvbi1zbTogQWxsb3cgMAphcyB2YWxpZCByZXR1
cm4gdmFsdWUiKSBmb3Igc3BlY2lhbCBjb21tYW5kcyBsaWtlIFNNX0dFVF9DSElQX0lEIHRoYXQg
ZG8gbm90CnJlcG9ydCBhIGxlbmd0aC4KCklmIFNlY3VyZSBNb25pdG9yIHJldHVybnMgMCBmb3Ig
YSBub24temVybyBTTV9FRlVTRV9SRUFELCBtZXNvbl9zbV9jYWxsX3JlYWQoKQpjb3BpZXMgc3Rh
bGUgZGF0YSBmcm9tIGZ3LT5zbV9zaG1lbV9vdXRfYmFzZSBpbnRvIHZhbCBhbmQgcmV0dXJucyAw
LiAgV2l0aCB0aGUKInJldCAmJiIgZ3VhcmQsIG1lc29uX2VmdXNlX3JlYWQoKSB0cmVhdHMgdGhh
dCAwLWJ5dGUgcmVhZCBhcyBzdWNjZXNzIGFuZApyZXR1cm5zIHN0YWxlIHNoYXJlZCBtZW1vcnkg
dG8gbnZtZW0gY2FsbGVycyBpbnN0ZWFkIG9mIC1FSU8uCgotLSAKU2FzaGlrbyBBSSByZXZpZXcg
wrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0L2NvdmVyLjE3OTYyODYzMjQuZ2l0Lmxl
ZUBrZXJuZWwub3JnP3BhcnQ9OQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtYW1sb2dpYwo=
