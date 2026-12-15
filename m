Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC5B606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 22:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W0yX9R6Z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xp5WzisI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=howjZfFXF8tNB/TX+BrO1q8n1tpkIpM8b1wA8zOCN5A=; b=W0yX9R6Zh/wqwBGo4gaKM1Hq68
	ZHWNFF9DJUNXz7HRbOB8sziyIp88cOB/stahtdiMS9lLmbZsQ+YR9nV6PvA3+rf7EWwN7RGJhGdEL
	yLq+BbABFWtn0p3fqCcYrHh/I4Pt8U/mgsDt/nI2oAHwE7IFif8SIPKzoca8QKoo9jqF3fIhVIq4B
	bVR0HHNghJBX4puwqnlExRFs+pQVzKIbyz22oJEQLtO02qFKU2OsYspacPMKYomzYEWCyO5ukBQjr
	POj4mHL359IrmHnt4OeKzzaHJhF47i7Ggrm+eADqBrtTBIGQPdYAE31LiJOAIWiyOunwVrRcuhdYF
	/jw5VkTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbIX-0000000Bl3S-41ki;
	Tue, 15 Dec 2026 22:47:05 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbIV-0000000Bl32-2f9h
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 22:47:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B51F5609D9;
	Tue, 15 Dec 2026 22:47:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AF061F00936;
	Tue, 15 Dec 2026 22:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374822;
	bh=FzonQwPCiM6k2IYq0EXI9Grvb/xZu4XMDW4COVcv2Bo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xp5WzisI/4Rc3yqgJd29sgac/5Z9cTPIDN8bs2Y1VBqXLg642So7oSDz9gsGND65Y
	 rtLQGCxnWnRIW49BWTIUyH7pFYVKn4hU+VA2fUhkx1u7GDkas+xsRkjrMsr3r6BfZH
	 Wrw11+jqV5DbHDhuvRoTIlEpsxjx67kySqBNZs3izrd+uxYb9l8g8ehvArlvy8d/nJ
	 AcSPlmufu8FM9wdVjkY7rO5p3KKHlL2oyBNcXOid+hJFGvsdFridkIT6VObVULPme8
	 BmaWelmzUYxA22XD3Cz4mHNHbF7M2qtjCBchKnS06o66MPIYfAxxIARBrwX5JeGUdh
	 C1Dp05SxiXofw==
Message-ID: <sashiko-outbox-271534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] arm64: dts: amlogic: t7: khadas-vim4: describe the
 eMMC reset line
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261215224031.292008-2-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
 <20261215224031.292008-2-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 22:47:01 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gYXJtNjQ6IGR0czogYW1sb2dp
YzogbWlzc2luZyBGaXhlcyB0cmFpbGVyIGZvciBjb21taXQKICAwMDMwODBjZjJjNGEKLS0KCmNv
bW1pdCA5ZDk4ZjAzOTY1OGNlMjJlY2E2MWYxNzEyZjFiMzI0ZjVkNmI0OWVlCkF1dGhvcjogTHVj
YXMgVGFudXJlIDx0YW51cmVAbGludXguY29tPgoKPiBhcm02NDogZHRzOiBhbWxvZ2ljOiB0Nzog
a2hhZGFzLXZpbTQ6IGRlc2NyaWJlIHRoZSBlTU1DIHJlc2V0IGxpbmUKPgo+IFRoZSBlTU1DIHJl
c2V0IHBpbiBpcyB3aXJlZCB0byBHUElPQl85IHRocm91Z2ggYSAwIG9obSByZXNpc3RvciwgYnV0
Cj4gdGhlIGRldmljZSB0cmVlIGRvZXMgbm90IG1lbnRpb24gaXQsIHNvIExpbnV4IG5ldmVyIHJl
c2V0cyB0aGUgY2hpcC4gSXQKPiB0YWtlcyB0aGUgY2FyZCBpbiB3aGF0ZXZlciBzdGF0ZSB0aGUg
Ym9vdGxvYWRlciBvciB0aGUgcHJldmlvdXMga2VybmVsCj4gbGVmdCBpdCBpbiwgd2hpY2ggaXMg
d2hhdCBhIHdhcm0gcmVib290IG9yIGEgY3Jhc2hlZCBrZXJuZWwgaGFuZHMgb3Zlci4KPgo+IEV2
ZXJ5IG90aGVyIEFtbG9naWMgYm9hcmQgd2l0aCBhbiBlTU1DIGRlc2NyaWJlcyB0aGlzIGxpbmUg
dGhyb3VnaAo+IG1tYy1wd3JzZXEtZW1tYywgd2hpY2ggcHVsc2VzIGl0IGJlZm9yZSB0aGUgY2Fy
ZCBpcyBpbml0aWFsaXNlZC4gRG8gdGhlCj4gc2FtZSBoZXJlLgo+Cj4gU2lnbmVkLW9mZi1ieTog
THVjYXMgVGFudXJlIDx0YW51cmVAbGludXguY29tPgoKW1NldmVyaXR5OiBMb3ddClRoaXMgZml4
ZXMgdGhlIG1pc3NpbmcgZU1NQyByZXNldCBwb3dlciBzZXF1ZW5jZSBvbiAmc2RfZW1tY19jLCB3
aGljaAp3YXMgZW5hYmxlZCB3aXRoIGFsd2F5cy1vbiBzdXBwbHkgcmVndWxhdG9ycyB3aXRob3V0
IG1tYy1wd3JzZXEuICBTaG91bGQKdGhpcyBpbmNsdWRlOgoKICBGaXhlczogMDAzMDgwY2YyYzRh
ICgiYXJtNjQ6IGR0czogYW1sb2dpYzogdDc6IGtoYWRhcy12aW00OiBBZGQgTU1DIG5vZGVzIikK
Ci0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQv
MjAyNjEyMTUyMjQwMzEuMjkyMDA4LTEtdGFudXJlQGxpbnV4LmNvbT9wYXJ0PTEKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFp
bGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
