Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CCB606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 09:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fXJsnlPX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWWlap2I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2Kr4lXJ0hqgfr5ptnXrZQPwwvtxqXMp4j/L1/VVZz18=; b=fXJsnlPXGR94eNmC3XMys6qOfr
	dK927mhF98VXi1Z9IS+xAED7DNfdV09Huq5dkow0/pqIeWwbCoMpBYaVBAfMFrHEyE0wp96JELEgK
	5a2BOqS5U9iD34M/JN6CMHff3hmIC9+lSFaB4Cb6vynQGvhWXyDwMpzSAomaCN8QP2REPvGy4w0kM
	sZimZqP+xmKFUQuaRzh8U+u9B8FKZ4cPihuOAmiluZtla4fnJfOp3nMzFHMEHEroW0clbLpDB6kYM
	TPUggm5nhCSODIUs9QknkmdeaPKv13OPjBYYx6p8o8mEPvpGyXmLVrHXNDacJcm19CFKYYeJxeIK7
	vEP3yvaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJsS-000000079gE-0W41;
	Tue, 01 Dec 2026 09:10:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJsQ-000000079fk-2cIW
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 09:10:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1712E6062E;
	Tue,  1 Dec 2026 09:10:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 309F51F00897;
	Tue,  1 Dec 2026 09:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116217;
	bh=KLjlcdHdkRqOQfyMZ6444e2ALwsm8qCHc2bzxQriv+w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RWWlap2IfhqncXB0/OlxiQsTyrzXzhIpaJo6s65Q4vrNRDT6B3r7Y4dJlYXxflnt/
	 /JRLV7fXsdzAYdgFYuXPpSPivz9KeLdfZgYENgITMITW/0w2Fa5tUjzfkvcKwEVdQ4
	 hKldVCkEc2znbcmAIAe7/mE62JVW01K6rDEUSmRqbEg3528M/DwwRiB6cPd6xGNsap
	 OGJrQDAWWIYmoIQIcScX63V4DVTjv9Nc88GfZhbugMKzClL6/GLIcQHnnO0c1V5MRK
	 x1H7rn/bQkxbETC9ZrJxsbAb2hgxUYEcAJbvu8eO19KcwMk6vJotPnG1tCz5j6rA8B
	 0vdSwr5hPGXIg==
Message-ID: <sashiko-outbox-242919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC RFT v3 01/13] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
Date: Tue, 01 Dec 2026 09:10:14 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBkaXZpZGVyOiBk
aXZpZGVyX3JvX2RldGVybWluZV9yYXRlKCkgaWdub3JlcwogIENMS19ESVZJREVSX0FMTE9XX1pF
Uk8KLS0KCmNvbW1pdCA0ZTc1OWI4NTIxN2YxNmQxNzk4ODNjZDJhNjA3ZDUxMmE4YTdjMGE1CkF1
dGhvcjogSmlhbiBIdSA8amlhbi5odUBhbWxvZ2ljLmNvbT4KCmNsazogZGl2aWRlcjogQWRkIENM
S19ESVZJREVSX0lOVkFMSURfWkVSTyBmbGFnCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBDTEtfRElW
SURFUl9JTlZBTElEX1pFUk8gZmxhZyBzbyBkaXZpZGVyX3JlY2FsY19yYXRlKCkKcmV0dXJucyAw
IGluc3RlYWQgb2YgcGFyZW50X3JhdGUgd2hlbiB0aGUgZGVjb2RlZCBkaXZpc29yIGlzIHplcm8s
IGFuZAptYWtlcyBkaXZpZGVyX3JvX2RldGVybWluZV9yYXRlKCkgcmV0dXJuIC1FSU5WQUwgb24g
YSB6ZXJvIGRpdmlzb3IuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2Nsay9jbGstZGl2aWRlci5j
IGIvZHJpdmVycy9jbGsvY2xrLWRpdmlkZXIuYwo+IGluZGV4IGY2ODIxNmM2NWQzZGYuLjc0YWUy
MDNlNWZmOGEgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9jbGsvY2xrLWRpdmlkZXIuYwo+ICsrKyBi
L2RyaXZlcnMvY2xrL2Nsay1kaXZpZGVyLmMKPiBAQCAtMTQzLDYgKzE0Myw5IEBAIHVuc2lnbmVk
IGxvbmcgZGl2aWRlcl9yZWNhbGNfcmF0ZShzdHJ1Y3QgY2xrX2h3ICpodywgdW5zaWduZWQgbG9u
ZyBwYXJlbnRfcmF0ZSwKPiAgCj4gIAlkaXYgPSBfZ2V0X2Rpdih0YWJsZSwgdmFsLCBmbGFncywg
d2lkdGgpOwo+ICAJaWYgKCFkaXYpIHsKPiArCQlpZiAoZmxhZ3MgJiBDTEtfRElWSURFUl9JTlZB
TElEX1pFUk8pCj4gKwkJCXJldHVybiAwOwo+ICsKPiAgCQlXQVJOKCEoZmxhZ3MgJiBDTEtfRElW
SURFUl9BTExPV19aRVJPKSwKPiAgCQkJIiVzOiBaZXJvIGRpdmlzb3IgYW5kIENMS19ESVZJREVS
X0FMTE9XX1pFUk8gbm90IHNldFxuIiwKPiAgCQkJY2xrX2h3X2dldF9uYW1lKGh3KSk7Cj4gQEAg
LTM4MCw2ICszODMsOCBAQCBpbnQgZGl2aWRlcl9yb19kZXRlcm1pbmVfcmF0ZShzdHJ1Y3QgY2xr
X2h3ICpodywgc3RydWN0IGNsa19yYXRlX3JlcXVlc3QgKnJlcSwKPiAgCWludCBkaXY7Cj4gIAo+
ICAJZGl2ID0gX2dldF9kaXYodGFibGUsIHZhbCwgZmxhZ3MsIHdpZHRoKTsKPiArCWlmICghZGl2
KQo+ICsJCXJldHVybiAtRUlOVkFMOwoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgcmV0dXJuaW5n
IC1FSU5WQUwgaGVyZSB1bmNvbmRpdGlvbmFsbHkgYnJlYWsgcmVhZC1vbmx5IGRpdmlkZXJzIHdo
ZXJlCmEgemVybyBkaXZpc29yIGlzIGEgdmFsaWQgZGl2aWRlLWJ5LW9uZSBieXBhc3MgKHN1Y2gg
YXMgdGhvc2UgdXNpbmcKQ0xLX0RJVklERVJfT05FX0JBU0VEIHwgQ0xLX0RJVklERVJfQUxMT1df
WkVSTywgbGlrZSBERUZJTkVfU0cyMDQ0X0RJVl9STwppbiBkcml2ZXJzL2Nsay9zb3BoZ28vY2xr
LXNnMjA0NC5jKT8KCldoZW4gQ0xLX0RJVklERVJfSU5WQUxJRF9aRVJPIGlzIG5vdCBzZXQsIGRp
dmlkZXJfcmVjYWxjX3JhdGUoKSB0cmVhdHMKIWRpdiBhcyBhIHBhc3MtdGhyb3VnaCBhbmQgcmV0
dXJucyBwYXJlbnRfcmF0ZSwgd2hlcmVhcwpkaXZpZGVyX3JvX2RldGVybWluZV9yYXRlKCkgbm93
IHJlamVjdHMgaXQgd2l0aCAtRUlOVkFMIGluc3RlYWQgb2YgdHJlYXRpbmcKZGl2IGFzIDEuICBU
aGlzIGJyZWFrcyBjbGtfcm91bmRfcmF0ZSgpLCBjbGtfc2V0X3JhdGUoKSBhbmQgcGFyZW50IHJh
dGUKcHJvcGFnYXRpb24gYWNyb3NzIHJlYWQtb25seSBieXBhc3MgZGl2aWRlcnMgd2hlbiB0aGUg
cmVnaXN0ZXIgcmVhZHMgMC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hp
a28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDEtbWVzb25fcmVmYWN0b3Jfbi12My0wLWY4NWE0NDYw
ZmQ4MEBhbWxvZ2ljLmNvbT9wYXJ0PTEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LWFtbG9naWMK
