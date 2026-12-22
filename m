Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3992F606A338
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 21:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wr5OXi3D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Old0vbYo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vwIFQLZY2a3YgMLPSMJz0CCQzgR7OrwnWr2Y5GFLt3g=; b=Wr5OXi3Dsu5tIml5+tm35t/9Os
	cgoe03cqehkCxgK1XlpU6T9dxEYzzJS1vpn37Jqm6Co9dM/GxgramPKtUaRlmrtGit/16WE/R09ZA
	96IaCiso4F2sz/xfOyCym5qUrUGrdLCnjQU4UKkSwsReNCzI5i7wwKS+maXZjYwZB3rSfQ8lOhVMF
	DU38stbDYSWHmCkj9vvC96DaYtk6m8TAy2VWzocsuGVpaXGZ7tni8pxBpsFZuaWPFK//oRfy+bx8j
	lyqfhTLE1j8w9AOCjgw8kvtGXjwCf7rtISVAA3Pn25EmBXkUmAP9f0l6BIBBhUPdqYcsVoWBx9Xfc
	8zuug1xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6xs-0000000Ba3s-16Jq;
	Tue, 22 Dec 2026 21:00:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6xr-0000000Ba3i-0VuV
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 21:00:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A779E44D04;
	Tue, 22 Dec 2026 21:00:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6525E1F000DE;
	Tue, 22 Dec 2026 21:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973206;
	bh=cvOplYppAdh2vWm3IkxlmOzdqdd4XsCO9F9QZotC3p8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Old0vbYodxOrltDUt+Mj8SlTkuLuhZHP4XmePVgdDO7cDH+mjMMhi42YvJ4vUSuoO
	 xBuY/8X61nk2ZgV71By62PPM5lZ4vU5CYKSsrygnsqLTXMNyzWkZJy/GZVzW6AWMAi
	 3kF0PDP384Gs1GjIYyQ0MlxtzftmkIovsorYpEi5mvCqM6J3MNm05GrOaYwbG5NqVE
	 7IAwnVmnziZtE3AcJM+EM7IHqZQdhErT9LOKlNU1qN37DSlfkCn9FPpOtTLUTPFAj7
	 7hpudAw8ssVTW5dcpbdwgHv1Ktq6V44kV9Xq2xQ3knoDOsz/M51TTtkYnUkl0fIIqL
	 4IhLJNQv27q8A==
Message-ID: <sashiko-outbox-284984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 09/13] clk: meson: pll: add optional prepare_lock
 callback
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml_pll_clock-v4-9-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
 <20261222-aml_pll_clock-v4-9-ea35e7707803@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 21:00:06 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBtZXNvbjogcGxs
OiBwcmVwYXJlX2xvY2soKSBvbWl0dGVkIGZyb20KICBtZXNvbl9jbGtfcGxsX2VuYWJsZSgpCi0t
Cgpjb21taXQgNTI5MWM4YjA0YTZiMmVmMmYzZGE3Y2JhMWEyMTU2ZjlhYWNlOTcyMApBdXRob3I6
IFJvbmFsZCBDbGF2ZWF1IDxsaW51eC1rZXJuZWwtZGV2QGFsaWVsLmZyPgoKY2xrOiBtZXNvbjog
cGxsOiBhZGQgb3B0aW9uYWwgcHJlcGFyZV9sb2NrIGNhbGxiYWNrCgpUaGlzIGNvbW1pdCBhZGRz
IGFuIG9wdGlvbmFsIHByZXBhcmVfbG9jaygpIGNhbGxiYWNrIHRvIHN0cnVjdAptZXNvbl9jbGtf
cGxsX2RhdGEgYW5kIGludm9rZXMgaXQgZnJvbSBfX21lc29uX2Nsa19wbGxfc2V0X3JhdGUoKSBh
ZnRlcgpwcm9ncmFtbWluZyB0aGUgbXVsdGlwbGllciBhbmQgZnJhY3Rpb25hbCBkaXZpZGVyIHZh
bHVlcy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvY2xrL21lc29uL2Nsay1wbGwuYyBiL2RyaXZl
cnMvY2xrL21lc29uL2Nsay1wbGwuYwo+IGluZGV4IDBmNzI5YWMxZjlkYTEuLmQyMzNiODE4ODdh
OTIgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9jbGsvbWVzb24vY2xrLXBsbC5jCj4gKysrIGIvZHJp
dmVycy9jbGsvbWVzb24vY2xrLXBsbC5jCj4gQEAgLTUwMCw2ICs1MDAsOSBAQCBzdGF0aWMgaW50
IF9fbWVzb25fY2xrX3BsbF9zZXRfcmF0ZShzdHJ1Y3QgY2xrX2h3ICpodywgdW5zaWduZWQgbG9u
ZyByYXRlLAo+ICAJCQltZXNvbl9wYXJtX3dyaXRlKGNsay0+bWFwLCAmcGxsLT5mcmFjX21vZGUs
ICEhZnJhYyk7Cj4gIAl9Cj4gIAo+ICsJaWYgKHBsbC0+cHJlcGFyZV9sb2NrKQo+ICsJCXBsbC0+
cHJlcGFyZV9sb2NrKGNsaywgbSwgZnJhYyk7Cj4gKwo+ICAJLyogSWYgdGhlIHBsbCBpcyBzdG9w
cGVkLCBiYWlsIG91dCBub3cgKi8KPiAgCWlmICghZW5hYmxlZCkKPiAgCQlyZXR1cm4gMDsKCltT
ZXZlcml0eTogTWVkaXVtXQpDYW4gbWVzb25fY2xrX3BsbF9lbmFibGUoKSBhdHRlbXB0IHRvIGxv
Y2sgdGhlIFBMTCB3aXRob3V0IHByZXBhcmVfbG9jaygpCmV2ZXIgYmVpbmcgY2FsbGVkPwoKSWYg
bWVzb25fY2xrX3BsbF9pbml0KCkgYXBwbGllcyBzdGF0aWMgaW5pdF9yZWdzIGRlZmF1bHRzIHRv
IHRoZSBhbmFsb2cgbG9vcApyZWdpc3RlcnMgd2hpbGUgbGVhdmluZyB0aGUgaGFyZHdhcmUgbXVs
dGlwbGllciB1bnRvdWNoZWQsIGEgY2xrX3NldF9yYXRlKCkKZm9yIHRoYXQgbWF0Y2hpbmcgcmF0
ZSByZXR1cm5zIGVhcmx5IGluIGNsa19jb3JlX3NldF9yYXRlX25vbG9jaygpIGFuZCBza2lwcwpv
cHMtPnNldF9yYXRlKCkuCgptZXNvbl9jbGtfcGxsX2VuYWJsZSgpIHRoZW4gdHJpZXMgdG8gbG9j
ayB0aGUgUExMIHdpdGggbWlzbWF0Y2hlZCBhbmFsb2cKbG9vcCBwYXJhbWV0ZXJzLCB3aGljaCBj
YW4gY2F1c2UgbWVzb25fY2xrX3BsbF93YWl0X2xvY2soKSB0byB0aW1lIG91dCB3aXRoCi1FSU8g
b3IgcHJvZHVjZSBhbiB1bnN0YWJsZSBjbG9jay4KCkNhbGxpbmcgcHJlcGFyZV9sb2NrKCkgYmVm
b3JlIHRoZSAhZW5hYmxlZCBjaGVjayBhbHNvIHJ1bnMgaXQgd2hpbGUgdGhlIFBMTAppcyBzdG9w
cGVkIGFuZCBvdXQgb2YgcmVzZXQuICBNb3ZpbmcgdGhlIGNhbGwgaW50byBtZXNvbl9jbGtfcGxs
X2VuYWJsZSgpCndoaWxlIHJlc2V0IGlzIGFzc2VydGVkLCByZWFkaW5nIG0gYW5kIGZyYWMgZnJv
bSBoYXJkd2FyZSwgd291bGQgY292ZXIgZXZlcnkKbG9jayBhdHRlbXB0LgoKLS0gClNhc2hpa28g
QUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyMi1hbWxf
cGxsX2Nsb2NrLXY0LTAtZWEzNWU3NzA3ODAzQGFsaWVsLmZyP3BhcnQ9OQoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5n
IGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
