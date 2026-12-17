Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C213D606A323
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 18:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0y7nj8AS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ioIwE46c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3lvF9GRH51e0tvK8MUTlgK1c37IPjxbw358SddIskk8=; b=0y7nj8ASMKHUNxdLIhkYIl/gf8
	9PDq7+arPImCIs0Yo+on3k6mjlkzuGhHy6XweQBi4iTLI41QtoiA1RcKetNO+kFXwLH1h3FoiISVU
	+tC4BWoAb1rplWwItolsw3rvSxCz3tZH9nXzi2iTh+8oFB4rqhVfdU6WYaox5JutnHyHQVbUn0XZY
	QE8jsiw5U/x9SvzyLGF48Ra1TF4JdHtl2Ahfm1WQ/IO9WEUwWWpQLsYawB02NOwL9yT//sG41TCmt
	H46spIzlhN8pa1V7tZP9VGB7q/3ua1T6yMGANyXWlchUNQRCLrIgRX5iHThcMzDC35Sec8ihefm+o
	ZWnTwSFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGJQ-000000007ul-05D6;
	Thu, 17 Dec 2026 18:34:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGJO-000000007ud-3MDq
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 18:34:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 59E8943D80;
	Thu, 17 Dec 2026 18:34:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 190101F000D9;
	Thu, 17 Dec 2026 18:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532482;
	bh=+ejnNsm8djoMkCsgES5rI1rq3UVmiSW+55P5FWG77JE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ioIwE46cmexrK3+Ue1q2TYA83XyL2YLTcxrG8xDzh2uWE/Tf3OozF3rBAGRKsu2BX
	 mIZiVPWhS8cSfHflw1kOwhXdugCH64Sv+97Pkzyu+6wdOAEKMa22Pu7L+ASZEil/3R
	 YwVEncPDxbFDMh2tMyFpEiMwJP0vX7jrKythEuGFJd5JvxTcmXseWkhK2tZXnPXd1W
	 UX+OedS4me7UJlALYaaYjM/U5jtERIoGQCLLzNycFJhYSIili4XaYrP9GgcGAXy1dY
	 /wERx1RjjlGy4JNts/c308rbKWp1qdKY5Bxy2tcz+8ueTagmZNkD0Mn48IhmLVAShG
	 nniLk7BunbqaQ==
Message-ID: <sashiko-outbox-275925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v3 07/11] clk: meson: pll: avoid infinite recursion
 when rolling back rate
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-aml_pll_clock-v3-7-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
 <20261217-aml_pll_clock-v3-7-a4a73d5a8d9a@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 18:34:41 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gY2xrOiBtZXNvbjogcGxsOiBp
bmNvbnNpc3RlbnQgbG9jay1mYWlsdXJlIGxvZ2dpbmcgYW5kIGlnbm9yZWQKICByb2xsYmFjayBl
cnJvcgotLQoKY29tbWl0IDA5OTkyNDNkZGNhODM4MDA5NDBhMzQ4ZTk3NTg1YzJiNmQ1N2M1YTAK
QXV0aG9yOiBSb25hbGQgQ2xhdmVhdSA8bGludXgta2VybmVsLWRldkBhbGllbC5mcj4KCmNsazog
bWVzb246IHBsbDogYXZvaWQgaW5maW5pdGUgcmVjdXJzaW9uIHdoZW4gcm9sbGluZyBiYWNrIHJh
dGUKClRoaXMgY29tbWl0IHNwbGl0cyBtZXNvbl9jbGtfcGxsX3NldF9yYXRlKCkgaW50byBhIGhl
bHBlciB0YWtpbmcgYQp0cnlfcm9sbGJhY2sgZmxhZyBzbyB0aGF0IGEgbG9jay1mYWlsdXJlIHJv
bGxiYWNrIG9ubHkgcnVucyBvbmNlIGluc3RlYWQgb2YKcmVjdXJzaW5nIGluZGVmaW5pdGVseS4K
Cj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvY2xrL21lc29uL2Nsay1wbGwuYyBiL2RyaXZlcnMvY2xr
L21lc29uL2Nsay1wbGwuYwo+IGluZGV4IDcyMDkyZTQ3N2M2OTIuLjBmNzI5YWMxZjlkYTEgMTAw
NjQ0Cj4gLS0tIGEvZHJpdmVycy9jbGsvbWVzb24vY2xrLXBsbC5jCj4gKysrIGIvZHJpdmVycy9j
bGsvbWVzb24vY2xrLXBsbC5jCgpbIC4uLiBdCgo+IEBAIC01MDUsMjAgKzUwNiwzMSBAQCBzdGF0
aWMgaW50IG1lc29uX2Nsa19wbGxfc2V0X3JhdGUoc3RydWN0IGNsa19odyAqaHcsIHVuc2lnbmVk
IGxvbmcgcmF0ZSwKPiAgCj4gIAlyZXQgPSBtZXNvbl9jbGtfcGxsX2VuYWJsZShodyk7Cj4gIAlp
ZiAocmV0KSB7Cj4gLQkJcHJfd2FybigiJXM6IHBsbCAlcyBkaWRuJ3QgbG9jaywgdHJ5aW5nIHRv
IHNldCBvbGQgcmF0ZSAlbHVcbiIsCj4gLQkJCV9fZnVuY19fLCBjbGtfaHdfZ2V0X25hbWUoaHcp
LCBvbGRfcmF0ZSk7Cj4gLQkJLyoKPiAtCQkgKiBGSVhNRTogRG8gd2UgcmVhbGx5IG5lZWQvd2Fu
dCB0aGlzIEhBQ0sgPwo+IC0JCSAqIEl0IGxvb2tzIHVuc2FmZS4gd2hhdCBoYXBwZW5zIGlmIHRo
ZSBjbG9jayBnZXRzIGludG8gYQo+IC0JCSAqIGJyb2tlbiBzdGF0ZSBhbmQgd2UgY2FuJ3QgbG9j
ayBiYWNrIG9uIHRoZSBvbGRfcmF0ZSA/IExvb2tzCj4gLQkJICogbGlrZSBhbiBpbmZpbml0ZSBy
ZWN1cnNpb24gaXMgcG9zc2libGUKPiAtCQkgKi8KPiAtCQltZXNvbl9jbGtfcGxsX3NldF9yYXRl
KGh3LCBvbGRfcmF0ZSwgcGFyZW50X3JhdGUpOwo+ICsJCWlmICh0cnlfcm9sbGJhY2spCj4gKwkJ
CXByX3dhcm4oIiVzOiBwbGwgJXMgZGlkbid0IGxvY2sgd2l0aCByYXRlICVsdVxuIiwKPiArCQkJ
CV9fZnVuY19fLCBjbGtfaHdfZ2V0X25hbWUoaHcpLCByYXRlKTsKPiArCQllbHNlCj4gKwkJCXBy
X2VycigiJXM6IHBsbCAlcyBkaWRuJ3QgbG9jayB3aXRoIHJhdGUgJWx1XG4iLAo+ICsJCQkJX19m
dW5jX18sIGNsa19od19nZXRfbmFtZShodyksIHJhdGUpOwo+ICsKPiArCQkvKiBGSVhNRTogRG8g
d2UgcmVhbGx5IG5lZWQvd2FudCB0aGlzIEhBQ0sgPyAqLwo+ICsJCWlmICh0cnlfcm9sbGJhY2sg
JiYgb2xkX3JhdGUpIHsKPiArCQkJcHJfd2FybigiJXM6IHRyeWluZyB0byByZXN0b3JlIG9sZCBy
YXRlICVsdVxuIiwKPiArCQkJCV9fZnVuY19fLCBvbGRfcmF0ZSk7Cj4gKwkJCV9fbWVzb25fY2xr
X3BsbF9zZXRfcmF0ZShodywgb2xkX3JhdGUsIHBhcmVudF9yYXRlLAo+ICsJCQkJCQkgZmFsc2Up
Owo+ICsJCX0KPiAgCX0KCltTZXZlcml0eTogTG93XQpTaG91bGQgdGhlIHByX3dhcm4vcHJfZXJy
IGNoZWNrIGdhdGUgb24gdHJ5X3JvbGxiYWNrICYmIG9sZF9yYXRlIHJhdGhlciB0aGFuCmp1c3Qg
dHJ5X3JvbGxiYWNrPyAgV2hlbiBvbGRfcmF0ZSBpcyAwIChmb3IgZXhhbXBsZSwgd2hlbiBhIHBy
ZS1kaXZpZGVyIHdpdGgKQ0xLX0RJVklERVJfSU5WQUxJRF9aRVJPIHlpZWxkcyBhIDAgcGFyZW50
IHJhdGUgYXQgYm9vdCksIHJvbGxiYWNrIGlzIHNraXBwZWQKYW5kIHRoZSB1bnJlY292ZXJlZCBs
b2NrIGZhaWx1cmUgaXMgb25seSBsb2dnZWQgd2l0aCBwcl93YXJuLgoKVGhlIHJldHVybiB2YWx1
ZSBvZiB0aGUgcm9sbGJhY2sgX19tZXNvbl9jbGtfcGxsX3NldF9yYXRlKCkgY2FsbCBpcyBhbHNv
Cmlnbm9yZWQuICBPbiBhIHJvdW5kLWRvd24gdGFibGUtYmFzZWQgUExMIHdob3NlIGluaXRpYWwg
b2xkX3JhdGUgaXMgYmVsb3cgdGhlCmxvd2VzdCB0YWJsZSBlbnRyeSwgbWVzb25fY2xrX2dldF9w
bGxfdGFibGUoKSByZXR1cm5zIC1FSU5WQUwgYW5kIHRoZSByb2xsYmFjawpleGl0cyBlYXJseSBi
ZWZvcmUgcmVzdG9yaW5nIHRoZSBvbGQgcGFyYW1ldGVycyBvciBsb2dnaW5nIHByX2Vyci4KCi0t
IApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAy
NjEyMTctYW1sX3BsbF9jbG9jay12My0wLWE0YTczZDVhOGQ5YUBhbGllbC5mcj9wYXJ0PTcKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9n
aWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
