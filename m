Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD60606A322
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 20:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KFdeYNnB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrFtf25A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RbKHdTy2m+mL/SZxO/rgtezouzI+kWP3z1U0FADhlXo=; b=KFdeYNnBco6gE+R/k3pt7+VcHn
	h6FfddJrrx8Es/2bPbuk4If6jF53fOXuN1bYQg7TOtKrF3pr3USSzpv6UnC6NKm7jDqr3sDrlnmbF
	GvrborSahib6ciHmkkhvFZtAZkFwMsYMVP7aBy8qVlJqtOFruMJT15HKWZmq+KYcyunnHuAE9/IYl
	K6AiSp5ZfIA8W1RApWlfHAMbix/kT0RIcPpmljKfrH0cQQpnAaHEBsVcQvtayJ6nIGLlriXAxeuX8
	9uR+kbrL5whvFj2+xyj1KoijUf6ylVfFlm+wJepMOVJoG98Uf4V8vW/WFtqTTJhGgWyi4fRAJsVED
	9mjefyMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDG7-0000000FvUB-47OA;
	Thu, 03 Dec 2026 20:18:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDFt-0000000FvTj-2SbB
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 20:18:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0806440BF7;
	Thu,  3 Dec 2026 20:18:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C451F0092B;
	Thu,  3 Dec 2026 20:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796329092;
	bh=9PTEOPHCW29xUkj7g95g/74USl7X159quxUsu04b37w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CrFtf25ArKbFGNxS5N55lTg6j3HdHpjq0uWHv6pGUwF2eESAlz1MZfoiO5gUOnAby
	 FzZxlE8vAmy4BEXxNZhP2KBYAG2qgZ6ZY8/azyAEiMgzA2dDTUxNxYdfuAquGVR19C
	 Xldmt2ZyXu5oBjgaPnZOnz8Ehu/XRS+JD//QsA/xLq1z8BuJy6xvdEK7MCS1sVMIsE
	 74jyXVHGI623x8YEJQccNaCmegfV4RcSmrwT3lSX6Pw5+kv1X7YNrcwkXDdwYZzADs
	 ErWL8xKrxSfXDqJjFtZ7If/fxLErMOP1AcvoJUMprrMMrfuUhXT81fMQbfciz1W+4W
	 hEE5jz/Ca7PGA==
Message-ID: <sashiko-outbox-248614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/9] drm/meson: honor framebuffer offsets for the
 primary plane
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261203-meson-g12a-osd2-v3-1-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
 <20261203-meson-g12a-osd2-v3-1-2cf76729b5d5@baylibre.com>
Date: Thu, 03 Dec 2026 20:18:11 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHJtL21lc29uOiB1bnZh
bGlkYXRlZCBmYi0+b2Zmc2V0c1swXSBhbGlnbm1lbnQgZm9yIE9TRDEKICBzY2Fub3V0Ci0tCgpj
b21taXQgYTc2YzU2YzUxYmJlMDFjNDVjYzA3NDEyNTlhZDE3MmQxZTZjZTAyNQpBdXRob3I6IEd1
aWxsYXVtZSBMYSBSb3F1ZSA8Z2xhcm9xdWVAYmF5bGlicmUuY29tPgoKZHJtL21lc29uOiBob25v
ciBmcmFtZWJ1ZmZlciBvZmZzZXRzIGZvciB0aGUgcHJpbWFyeSBwbGFuZQoKVGhpcyBjb21taXQg
YWRkcyBmYi0+b2Zmc2V0c1swXSB0byBnZW0tPmRtYV9hZGRyIHdoZW4gY29tcHV0aW5nCnByaXYt
PnZpdS5vc2QxX2FkZHIgaW4gbWVzb25fcGxhbmVfYXRvbWljX3VwZGF0ZSgpIHNvIHByaW1hcnkg
cGxhbmUgc2Nhbm91dApob25vcnMgdGhlIGZyYW1lYnVmZmVyIHBsYW5lIG9mZnNldC4KCj4gZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9wbGFuZS5jIGIvZHJpdmVycy9n
cHUvZHJtL21lc29uL21lc29uX3BsYW5lLmMKPiBpbmRleCBjMTdhZmU2NzEyZjkzLi43MTc0MDkz
MjI3ZmQ3IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9wbGFuZS5j
Cj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX3BsYW5lLmMKPiBAQCAtMzYzLDcg
KzM2Myw3IEBAIHN0YXRpYyB2b2lkIG1lc29uX3BsYW5lX2F0b21pY191cGRhdGUoc3RydWN0IGRy
bV9wbGFuZSAqcGxhbmUsCj4gIAkvKiBVcGRhdGUgQ2FudmFzIHdpdGggYnVmZmVyIGFkZHJlc3Mg
Ki8KPiAgCWdlbSA9IGRybV9mYl9kbWFfZ2V0X2dlbV9vYmooZmIsIDApOwo+Cj4gLQlwcml2LT52
aXUub3NkMV9hZGRyID0gZ2VtLT5kbWFfYWRkcjsKPiArCXByaXYtPnZpdS5vc2QxX2FkZHIgPSBn
ZW0tPmRtYV9hZGRyICsgZmItPm9mZnNldHNbMF07Cj4gIAlwcml2LT52aXUub3NkMV9zdHJpZGUg
PSBmYi0+cGl0Y2hlc1swXTsKPiAgCXByaXYtPnZpdS5vc2QxX2hlaWdodCA9IGZiLT5oZWlnaHQ7
Cj4gIAlwcml2LT52aXUub3NkMV93aWR0aCA9IGZiLT53aWR0aDsKCltTZXZlcml0eTogTWVkaXVt
XQpTaG91bGQgbWVzb25fcGxhbmVfYXRvbWljX2NoZWNrKCkgdmFsaWRhdGUgdGhlIGFsaWdubWVu
dCBvZiBmYi0+b2Zmc2V0c1swXQpiZWZvcmUgYWRkaW5nIGl0IHRvIGdlbS0+ZG1hX2FkZHI/CgpO
ZWl0aGVyIGRybV9nZW1fZmJfY3JlYXRlKCkgbm9yIG1lc29uX3BsYW5lX2F0b21pY19jaGVjaygp
IGNoZWNrcyBvZmZzZXQKYWxpZ25tZW50LiAgSW4gbGluZWFyIG1vZGUsIG1lc29uX2NhbnZhc19j
b25maWcoKSBwcm9ncmFtcyAoKGFkZHIgKyA3KSA+PiAzKSwKc2lsZW50bHkgcm91bmRpbmcgYSBu
b24tOC1ieXRlLWFsaWduZWQgb2Zmc2V0IChzdWNoIGFzIGEgNC1ieXRlIFhSR0I4ODg4Cm9mZnNl
dCkgdXAgYnkgdXAgdG8gNyBieXRlcy4KClRoYXQgc2hpZnRzIHRoZSBzY2Fub3V0IHN0YXJ0IGFu
ZCBjYW4gY2F1c2UgdGhlIENhbnZhcyBETUEgZW5naW5lIHRvIHJlYWQgdXAKdG8gNyBieXRlcyBw
YXN0IHRoZSBlbmQgb2YgYSB0aWdodGx5IHNpemVkIEdFTSBidWZmZXIuCgpJbiBBRkJDIG1vZGUs
IG1lc29uX2d4bV9hZmJjZF9zZXR1cCgpIHRydW5jYXRlcyBiaXRzIFszOjBdIGZvcgpPU0QxX0FG
QkNEX0hEUl9QVFIgYW5kIE9TRDFfQUZCQ0RfRlJBTUVfUFRSIHdoaWxlIGtlZXBpbmcgdGhlbSBp
bgpPU0QxX0FGQkNEX0NIUk9NQV9QVFIsIGFuZCBtZXNvbl9nMTJhX2FmYmNkX3NldHVwKCkgd3Jp
dGVzIG9zZDFfYWRkciB3aXRob3V0CmNoZWNraW5nIDY0LWJ5dGUgQUZCQyBoZWFkZXIgYWxpZ25t
ZW50LgoKUmVqZWN0aW5nIHVuYWxpZ25lZCBmYi0+b2Zmc2V0c1swXSB3aXRoIC1FSU5WQUwgaW4g
bWVzb25fcGxhbmVfYXRvbWljX2NoZWNrKCkKZm9yIGxpbmVhciAoOC1ieXRlKSBhbmQgQUZCQyBt
b2RlcyB3b3VsZCBhdm9pZCBzaWxlbnQgbWlzcHJvZ3JhbW1pbmcuCgotLSAKU2FzaGlrbyBBSSBy
ZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAzLW1lc29uLWcx
MmEtb3NkMi12My0wLTJjZjc2NzI5YjVkNUBiYXlsaWJyZS5jb20/cGFydD0xCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxp
bmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
