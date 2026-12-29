Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3827606A682
	for <linux-amlogic@archiver.kernel.org>; Tue, 29 Dec 2026 15:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wm1lq/Hb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IymOgo1h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MjCwseRZh2ApvEU/5ZMJu22f2IKkGzyIKpEICjDhFiY=; b=wm1lq/Hb50eYT5Tp8HNfNRztWz
	45Q0PJL8/zmHfbFmRCjpMto8/+RXf+WeBkxJxgsVquqcUAKv7OxPajrKeNPv18TDZzsAw4WbvG9eR
	L1nA2/innMne4pEVwp3BKsx3lGrNnA6gWRyjnn40c0zSpGQWKXMA/kkJjdK6G5+pd0j85FWrir/yX
	scuhCfE3Ev9cB9Fx83973uQe0rlbvUaaHSwMBvFGQjBnPB80tN4sCPOb9QcrVU36Oaptjop25K6ZN
	dBOaVt0g6uZUw3uSOa9lK/VcvdchaO+RL4IwdF36RFt4xNa2bKlN3P6oUwYzVXNpN+d4zauzZsQed
	Ejrd8cvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ2w-000000048l6-0KQY;
	Tue, 29 Dec 2026 15:23:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ2u-000000048ky-45kM
	for linux-amlogic@lists.infradead.org;
	Tue, 29 Dec 2026 15:23:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1B5F360E90;
	Tue, 29 Dec 2026 15:23:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DA0E1F000D9;
	Tue, 29 Dec 2026 15:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557807;
	bh=XQzKLjGCNrQ0WuuS2X8/n/ihnsclk9KIvRT7XD61f6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IymOgo1h2f+aW0KGKZee+lr2nPrn6zHCR/LGNtWDdYkvziAb1E858dKHkFUj7dc3W
	 jQNMl82VtrHHSjDyCLByi6+GIlM7xh+4vT575P8MuKlghkeHEWX2UN9st7uKKiywdR
	 R3VoUTn2GqbuKmIhR3ONhrQDHeUHiPf1vE5UiozAwVaisruOStMzRLxSP0G1JyOVFo
	 MmZqncd+qJ231Q0xUnhdzQc6JqiyJuytB7y7SGQV9VrT+R3Um9RXbdeGKqUDfoG/Hh
	 z239quHEKVReyV3Lo2zP5gVIwBAJgboob1CZbBICqNJNu1pi2XTO4nBv0oBRt/KbM/
	 Y1A1MT/ETO56w==
Message-ID: <sashiko-outbox-291719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 01/29] dmaengine: add tasklet-backed channel BH
 helpers
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-amlogic@lists.infradead.org, imx@lists.linux.dev, linux-arm-msm@vger.kernel.org, linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <597cef7c85ab46983cafdf311b9684727d5de66c.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
 <597cef7c85ab46983cafdf311b9684727d5de66c.1798555165.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 15:23:26 +0000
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZG1hZW5naW5lOiBrMy11ZG1h
OiB1ZG1hX3Byb2JlKCkgbXV0YXRlcyBpbnRlcm5hbCBkbWFfY2hhbgogIGJoX3dvcmtfZm4KLS0K
CmNvbW1pdCA3NGMwYzYxZGZlNTMxMTI0Yjc1Yjk4OTkyODczYzhlNjc4NWRjN2VkCkF1dGhvcjog
QWxsZW4gUGFpcyA8YWxsZW4ubGttbEBnbWFpbC5jb20+CgpkbWFlbmdpbmU6IGFkZCB0YXNrbGV0
LWJhY2tlZCBjaGFubmVsIEJIIGhlbHBlcnMKClRoaXMgY29tbWl0IGludHJvZHVjZXMgdGFza2xl
dC1iYWNrZWQgY2hhbm5lbCBib3R0b20taGFsZiBoZWxwZXJzCihkbWFlbmdpbmVfaW5pdF9iaCgp
LCBkbWFlbmdpbmVfc2NoZWR1bGVfYmgoKSwgYW5kIGRtYWVuZ2luZV9raWxsX2JoKCkpCmFuZCBj
b252ZXJ0cyB2aXJ0LWRtYSBhbmQgaXRzIGRpcmVjdCBjYWxsZXJzIGZyb20gdGhlIHByaXZhdGUg
dmlydC1kbWEKdGFza2xldCB0byB0aGUgbmV3IEFQSS4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMv
ZG1hL3RpL2szLXVkbWEuYyBiL2RyaXZlcnMvZG1hL3RpL2szLXVkbWEuYwo+IGluZGV4IDc4YTY3
Y2I5ZDZlMDAuLjE0Y2YzNGRiZTI3OWMgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9kbWEvdGkvazMt
dWRtYS5jCj4gKysrIGIvZHJpdmVycy9kbWEvdGkvazMtdWRtYS5jCgpbIC4uLiBdCgo+IEBAIC01
NjI3LDggKzU2MjcsOCBAQCBzdGF0aWMgaW50IHVkbWFfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2Rl
dmljZSAqcGRldikKPiAgCQlpZiAoIXVjLT5uYW1lKQo+ICAJCQlyZXR1cm4gLUVOT01FTTsKPiAg
CQl2Y2hhbl9pbml0KCZ1Yy0+dmMsICZ1ZC0+ZGRldik7Cj4gLQkJLyogVXNlIGN1c3RvbSB2Y2hh
biBjb21wbGV0aW9uIGhhbmRsaW5nICovCj4gLQkJdGFza2xldF9zZXR1cCgmdWMtPnZjLnRhc2ss
IHVkbWFfdmNoYW5fY29tcGxldGUpOwo+ICsJCS8qIE92ZXJyaWRlIHRoZSBkZWZhdWx0IHZjaGFu
IGNvbXBsZXRpb24gaGFuZGxlciAqLwo+ICsJCXVjLT52Yy5jaGFuLmJoX3dvcmtfZm4gPSB1ZG1h
X3ZjaGFuX2NvbXBsZXRlOwo+ICAJCWluaXRfY29tcGxldGlvbigmdWMtPnRlYXJkb3duX2NvbXBs
ZXRlZCk7Cj4gIAkJSU5JVF9ERUxBWUVEX1dPUksoJnVjLT50eF9kcmFpbi53b3JrLCB1ZG1hX2No
ZWNrX3R4X2NvbXBsZXRpb24pOwo+ICAJfQoKW1NldmVyaXR5OiBMb3ddClNob3VsZCB1ZG1hX3By
b2JlKCkgYXZvaWQgd3JpdGluZyBkaXJlY3RseSB0byB0aGUgaW50ZXJuYWwKc3RydWN0IGRtYV9j
aGFuIGJoX3dvcmtfZm4gZmllbGQ/Cgp2Y2hhbl9pbml0KCkgaGFyZGNvZGVzIHZjaGFuX2NvbXBs
ZXRlIHZpYSBkbWFlbmdpbmVfaW5pdF9iaCgpLCB3aGljaApyZWplY3RzIGEgc2Vjb25kIGNhbGwg
d2l0aCBXQVJOX09OKGNoYW4tPmJoX3dvcmtfaW5pdGlhbGl6ZWQpLiBEaXJlY3RseQphc3NpZ25p
bmcgYmhfd29ya19mbiBieXBhc3NlcyB0aGF0IEFQSSwgc2tpcHMgV1JJVEVfT05DRSgpIHBhaXJp
bmcgd2l0aApSRUFEX09OQ0UoY2hhbi0+Ymhfd29ya19mbiksIGFuZCBjb3VwbGVzIGszLXVkbWEg
dG8gdGhlIGludGVybmFsIEJIIGxheW91dC4KCkEgdmNoYW5faW5pdCgpIHZhcmlhbnQgYWNjZXB0
aW5nIGEgY3VzdG9tIGNhbGxiYWNrLCBvciBhIGRtYWVuZ2luZSBoZWxwZXIKdG8gb3ZlcnJpZGUg
aXQsIHdvdWxkIGtlZXAgY2FsbGVycyBvbiB0aGUgcHVibGljIEFQSS4KCi0tIApTYXNoaWtvIEFJ
IHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvY292ZXIuMTc5ODU1NTE2
NS5naXQuYWxsZW4ubGttbEBnbWFpbC5jb20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51
eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
