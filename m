Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B57606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 14:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dSXQEL2Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfWlqobm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1vROutnuALcDA3apPRpb2kMpIgb4dgaJ8D4FqIrAGiQ=; b=dSXQEL2YRKMPSrmZaJIxPeF8aO
	EP2Fk2TqmfKa+upV57FWqExvYJT3306CUQeH024sGC/b6dhgOHD5X2LtrKQIDRLUgWTNmYNIfu/uE
	hmExa72tHdeiyicFNNWi26wLzU1o7NpJv3Zy2Y2QTm/K+rB/7WOHdA+LRQdVA+q9nJkaCXB/YgTnP
	Qut0ymm40O5G4FspyvaA6UBlIRkOZG1g5+abMVldpeTswQwcdRg6O3AfYkP+uVfs1pm/bRsf8Jp4k
	OmgcbucGY2r1TtYeuJOJ7eAI5UgsAvPgPVLOXYWUZd1sKKLXD2XisvfozQQkgKv+Bng1oTtzYsdOQ
	lLS69KYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTto-0000000Atv5-3t7u;
	Tue, 15 Dec 2026 14:53:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTtn-0000000Atuo-283w
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 14:53:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 31A6F406D5;
	Tue, 15 Dec 2026 14:53:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6CAD1F00936;
	Tue, 15 Dec 2026 14:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346383;
	bh=sXaBLpDZavyJPj9gQd1WVkvtscwqGG43s5m093wCvVA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QfWlqobmv3BBzJtaHPBRYgv4wNAN1Tg8tGSWAOCyy1Gqvt36+9LbUWl13kLLc+zYj
	 ipZ4t8o5SmLUw6QmMEDRg8Jt8QLv93nn9XMAF6Kb7+4a/EI3w0hW4Qq9n2otWByx0Q
	 OfqzpANH9aAWX+A6xpOj6PdKWoO2lLtPuYyhbieZVKvZTizO5AATvznLpLiMtrZqwO
	 EYpB8CiOuyeZdkRQJP/orUHUxvmoo4+Y4C4dWziwriXSywtQipFPLkiRIigOnxqE8w
	 IM+kqj4FhP4ENAzboTAQAxtFHCvzjG0UOgQNV9QL1O5ZdAguIOS5pMDRzmow87+ebl
	 2r8DQnPDWD/xQ==
Message-ID: <sashiko-outbox-270884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] arm64: dts: amlogic: a1-c3-s4-t7: Add bus clock
 to PWM controller nodes
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261215-add-t7-sys-pwm-clk-v6-3-1424cd414ba5@aliel.fr>
References: <20261215-add-t7-sys-pwm-clk-v6-0-1424cd414ba5@aliel.fr>
 <20261215-add-t7-sys-pwm-clk-v6-3-1424cd414ba5@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:53:02 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gYXJtNjQ6IGR0czogYW1s
b2dpYzogdGhpcmQgUFdNIGNsb2NrIGJyZWFrcyBwd20tbWVzb24gd2l0aG91dAogIGRyaXZlciB1
cGRhdGUKLS0KCmNvbW1pdCA4NzIyYzU3OGQzNWE2Nzk4ZGMzYmRhZWU1YWZlODE5ZWNkNzVkZThl
CkF1dGhvcjogUm9uYWxkIENsYXZlYXUgPGxpbnV4LWtlcm5lbC1kZXZAYWxpZWwuZnI+Cgphcm02
NDogZHRzOiBhbWxvZ2ljOiBhMS1jMy1zNC10NzogQWRkIGJ1cyBjbG9jayB0byBQV00gY29udHJv
bGxlciBub2RlcwoKVGhpcyBjb21taXQgYWRkcyB0aGUgcGVyaXBoZXJhbCBidXMgY2xvY2sgYXMg
YSB0aGlyZCBlbnRyeSBpbiBjbG9ja3MgYW5kCmFkZHMgY2xvY2stbmFtZXMgKCJjaGFubmVsLWEi
LCAiY2hhbm5lbC1iIiwgImJ1cyIpIHRvIHRoZSBQV00gY29udHJvbGxlcgpub2RlcyBpbiB0aGUg
QW1sb2dpYyBBMSwgQzMsIFM0LCBhbmQgVDcgZGV2aWNlIHRyZWVzLgoKWyAuLi4gXQoKPiBkaWZm
IC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLXM0LmR0c2kgYi9hcmNo
L2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tczQuZHRzaQo+IGluZGV4IGEwYjQ3YzUwNWFi
NTMuLjhmNmJjNTBhZDI1Y2IgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxv
Z2ljL21lc29uLXM0LmR0c2kKPiArKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVz
b24tczQuZHRzaQoKWyAuLi4gXQoKPiBAQCAtNzIxLDcgKzcyOSw5IEBAIHB3bV9pajogcHdtQDYw
MDAwIHsKPiAgCQkJCWNvbXBhdGlibGUgPSAiYW1sb2dpYyxtZXNvbi1zNC1wd20iOwo+ICAJCQkJ
cmVnID0gPDB4MCAweDYwMDAwIDB4MCAweDI0PjsKPiAgCQkJCWNsb2NrcyA9IDwmY2xrY19wZXJp
cGhzIENMS0lEX1BXTV9JPiwKPiAtCQkJCQkgPCZjbGtjX3BlcmlwaHMgQ0xLSURfUFdNX0o+Owo+
ICsJCQkJCSA8JmNsa2NfcGVyaXBocyBDTEtJRF9QV01fSj4sCj4gKwkJCQkJIDwmY2xrY19wZXJp
cGhzIENMS0lEX1BXTV9JSj47Cj4gKwkJCQljbG9jay1uYW1lcyA9ICJjaGFubmVsLWEiLCAiY2hh
bm5lbC1iIiwgImJ1cyI7Cj4gIAkJCQkjcHdtLWNlbGxzID0gPDM+Owo+ICAJCQkJc3RhdHVzID0g
ImRpc2FibGVkIjsKPiAgCQkJfTsKCltTZXZlcml0eTogTWVkaXVtXQpEb2VzIGFkZGluZyBhIHRo
aXJkIGNsb2NrIHRvIHRoZSBBMSwgQzMsIFM0LCBhbmQgVDcgUFdNIG5vZGVzIGJyZWFrCm1lc29u
X3B3bV9wcm9iZSgpIG9uIGtlcm5lbHMgd2l0aG91dCB0aGUgY29tcGFuaW9uIGRyaXZlciBjaGFu
Z2U/CgpTaW5jZSA2ZGE2ZDhiZWIyN2UgKCJwd206IG1lc29uOiBVc2UgYnVsayBBUEkgZm9yIHBl
ci1jaGFubmVsIGNsb2NrcyIpLAptZXNvbl9wd21faW5pdF9jaGFubmVsc19wZXJfY2hhbm5lbF9j
bGsoKSBjYWxscyBkZXZtX2Nsa19idWxrX2dldF9hbGwoKSBhbmQKZmFpbHMgcHJvYmUgd2l0aCAt
RUlOVkFMIHdoZW4gdGhlIGNsb2NrIGNvdW50IGRpZmZlcnMgZnJvbSBjaGlwLT5ucHdtICgyKToK
CmRyaXZlcnMvcHdtL3B3bS1tZXNvbi5jOm1lc29uX3B3bV9pbml0X2NoYW5uZWxzX3Blcl9jaGFu
bmVsX2NsaygpIHsKICAgIC4uLgoJaWYgKG51bSAhPSBjaGlwLT5ucHdtKQoJCXJldHVybiBkZXZf
ZXJyX3Byb2JlKGRldiwgLUVJTlZBTCwKCQkJCSAgICAgImV4cGVjdGVkICV1IGNsb2NrcywgZ290
ICVkXG4iLAoJCQkJICAgICBjaGlwLT5ucHdtLCBudW0pOwogICAgLi4uCn0KCkJlY2F1c2UgYXJj
aC9hcm02NC9ib290L2R0cy9hbWxvZ2ljLyBjaGFuZ2VzIG5vcm1hbGx5IG1lcmdlIHNlcGFyYXRl
bHkgZnJvbQpkcml2ZXJzL3B3bS8sIGFwcGx5aW5nIHRoaXMgcGF0Y2ggd2l0aG91dCBjb21taXQg
InB3bTogbWVzb246IEFkZCBvcHRpb25hbApidXMgY2xvY2sgZm9yIFM0IFBXTSIgYWxyZWFkeSBw
cmVzZW50IGNhdXNlcyBhbGwgMjIgbW9kaWZpZWQgUFdNIG5vZGVzIHRvCmZhaWwgcHJvYmUsIGJy
ZWFraW5nIGNvbnN1bWVycyBsaWtlIHRoZSBhbHdheXMtb24gdmRkY3B1IHB3bS1yZWd1bGF0b3Iu
CgpTaG91bGQgdGhpcyBEVFMgdXBkYXRlIGJlIGRlZmVycmVkIHVudGlsIHRoZSBkcml2ZXIgY2hh
bmdlIGlzIGluIGEgcmVsZWFzZWQKa2VybmVsLCBvciBoYXZlIHRoZSBjcm9zcy10cmVlIGRlcGVu
ZGVuY3kgZG9jdW1lbnRlZCBpbiB0aGUgY29tbWl0IG1lc3NhZ2U/CgotLSAKU2FzaGlrbyBBSSBy
ZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjE1LWFkZC10Ny1z
eXMtcHdtLWNsay12Ni0wLTE0MjRjZDQxNGJhNUBhbGllbC5mcj9wYXJ0PTMKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGlu
ZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
