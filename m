Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9193B606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 09:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HoN7ANwI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wdbg2Q+q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rCwB48kUcew+k8S1vxJM/S3N6nO1ccmZponobmUhMcM=; b=HoN7ANwISxrkTB+3qWc8fIQkax
	E9YFPwho/DokkOsYi4NP4zX3HQvaci5nVPPZI7pa6RG+YwGoT8qpVGZCQ15eFpI3kmZ2oIljGmONy
	MaZO/aeeT0TfzVgaj9mRqHhTiUHuwdOE8SAk9NFaKIQLFb41s4amk9gD9SFgH5ikWVfR/4j9nkeM5
	9zmQ5ydOOlENs1M3le9/5kZ5LmSHpmYzEuuC0F6hAXPWOQ4Kxu2AjW3quuOOwoik6sgiXCnw8w1Ei
	1Pj9R9JoWJV9zDOwC8R/qZSzjr2/fhIIvAsUUvKgGTU1Wjyk1okWPBJeIKH/LYRJ57ThIEHdzXYWK
	9o2LB0kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJto-000000079uF-14uU;
	Tue, 01 Dec 2026 09:11:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJtm-000000079ts-03Lf
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 09:11:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7831760E78;
	Tue,  1 Dec 2026 09:11:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5774F1F00893;
	Tue,  1 Dec 2026 09:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116300;
	bh=ajH8vvmVAYG9FpB5O3ZrAtnXASTKj9sQDm1uGnhb36w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wdbg2Q+qx6qM85kpNIrb4DQV4ifuVJfwT/cEg9MofITxmSUvoz+c4hV72sm+dTIjX
	 KhFCI4627zrtDFbkOpTgXVah6gfjNGJtAGG2fqM0yV6by0U8Iuy0Kln1g1lBH7lvAj
	 yqLZuUwFljCkBx7C6gIjrvx7nTk6vNNNC+Cx37Qqwev8E8tCAaAI/XpJH8PxT5w7Pv
	 Y4nGkqqIGofAb+d8GZ6WLEVe2sPFxlAJZzRf0DqueB0uz28OsXCiNd9dE5H1pFasgj
	 +h++FtHS3YTngg4LfCGaJ/T8Jdy1lEXhfk1F/eDCkAkuuudJeHS+1dvup3p3hXMOQb
	 736cpPSOAbY8g==
Message-ID: <sashiko-outbox-242922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC RFT v3 04/13] clk: meson: axg: Model the PLL
 pre-divider as a divider clock
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
Date: Tue, 01 Dec 2026 09:11:39 +0000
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gY2xrOiBtZXNvbjogYXhnOiBj
b21taXQgbWVzc2FnZSBuYW1lcyBHUDEgUExMIGluc3RlYWQgb2YgR1AwIFBMTAotLQoKY29tbWl0
IDc5ODlmZjMwOGRjYmVmZTEzYzljNmE0MTlkMmU4ZDU1MjkxNDM4MmIKQXV0aG9yOiBKaWFuIEh1
IDxqaWFuLmh1QGFtbG9naWMuY29tPgoKY2xrOiBtZXNvbjogYXhnOiBNb2RlbCB0aGUgUExMIHBy
ZS1kaXZpZGVyIGFzIGEgZGl2aWRlciBjbG9jawoKVGhpcyBjb21taXQgbW9kZWxzIHRoZSBBWEcg
UExMIHByZS1kaXZpZGVycyBhcyBzZXBhcmF0ZSBkaXZpZGVyIGNsb2NrcwpwYXJlbnRpbmcgdGhl
IERDT3MgYW5kIHJlcGxhY2VzIGF4Z19ncDBfcGxsX3BhcmFtc190YWJsZSB3aXRoCmF4Z19ncDBf
cGxsX211bHRfcmFuZ2UuCgo+IFRoZSBHUDEgUExMIHRhYmxlIGxpc3RzIGNvbnRpZ3VvdXMgbXVs
dGlwbGllcnMsIGRlc2NyaWJlIGl0IHdpdGggYQo+IHBsbF9tdWx0X3JhbmdlIGluc3RlYWQgb2Yg
YSB0YWJsZS4KCltTZXZlcml0eTogTG93XQpUaGlzIGlzbid0IGEgYnVnLCBidXQgdGhlIGNvbW1p
dCBtZXNzYWdlIHJlZmVycyB0byB0aGUgR1AxIFBMTCB0YWJsZSwKd2hlcmVhcyBBWEcgaGFzIG5v
IEdQMSBQTEwgYW5kIHRoZSBwYXRjaCBjb252ZXJ0cyBheGdfZ3AwX3BsbF9wYXJhbXNfdGFibGUK
KHVzZWQgYnkgYXhnX2dwMF9wbGxfZGNvIGFuZCBheGdfaGlmaV9wbGxfZGNvKSB0byBheGdfZ3Aw
X3BsbF9tdWx0X3JhbmdlLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlr
by5kZXYvIy9wYXRjaHNldC8yMDI2MTIwMS1tZXNvbl9yZWZhY3Rvcl9uLXYzLTAtZjg1YTQ0NjBm
ZDgwQGFtbG9naWMuY29tP3BhcnQ9NAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0Bs
aXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtYW1sb2dpYwo=
