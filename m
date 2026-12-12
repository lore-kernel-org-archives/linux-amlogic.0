Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC952606A31A
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 12:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y9gUQLGP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZKUSmNd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dGAfHWXCIRWXNhID7pHcZhuOkTGR0583DjyvGK5LGRc=; b=Y9gUQLGPiDjTFTQz+SDh+ZTzVa
	C2pXUZxJQf31wbL1S1MzBsNhCnluUBTKeE4wBAB4DMDUSHniQEcPITiZV6cBgBuo9OVzVdrw4iTRE
	VWZkVFv0VqgqQOvBmat6V22XkTJzov04oDEgZHOPXmzRHSA5zDjkFgcaDBt3fuvds3JWOgn9EM3YO
	6mcTqp53eDSXSrvpcthIYScefXRb5icqA7nkE6XnlqIRY4mOssMrGc6vCR2u26QD2cAGW4NvPYUwL
	LcTTswkOKp0SMw4aMjQMGM3Lnr5XPT0igX01KAzqHP5E4l9wZOiPyFw9OELcrv7RbLbNII+UxBbXI
	skL5n1kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLxa-000000030YO-0Ape;
	Sat, 12 Dec 2026 12:12:18 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLxN-000000030Vu-1bCf;
	Sat, 12 Dec 2026 12:12:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BFE9044FAC;
	Sat, 12 Dec 2026 12:12:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E2451F00936;
	Sat, 12 Dec 2026 12:12:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797077524;
	bh=MEQp8Yqi34w1p+lEvV2HcpvASwgkkTXBrbtFgVpFdx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PZKUSmNduxCLrLrtb8bSoRBJjuzfLk3dvOlkJUckl14kIu4wo8s5FFN6T7w06He1W
	 AEhxY5Cn/3UE+NEjxzs209S8RpASH3UH6nEiXBdXGkTQNU2DkjG0L2ktXK4yZw+8z3
	 9M0lFUpITsHaYywK2jKMr04CkwU9iSDwOGv7Tya2X6eApSdb1q1O2t+AIhUPhmDQBQ
	 cJWRpa/kB7tbBiaYuAQq2wosP5xgzgXUo8VmthCTvakXlr8LdFbmk7OR8tHU3pAQLF
	 vZaRVOpNJURh/vzmr2whTpuPJn7O2JjsX4U7SC/tjpg/DD5102ssXTTV5qR3nHzvNJ
	 R84mizBC39Ttg==
Message-ID: <sashiko-outbox-265512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 9/9] arm64: dts: amlogic: t7: add the USB3 PHY
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261212103055.170862-10-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
 <20261212103055.170862-10-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 12:12:03 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBtZXNvbjogdDdf
cGNpZV9wbGxfZGNvIG1pc3NpbmcgdGFibGUgYnJlYWtzCiAgYXNzaWduZWQtY2xvY2stcmF0ZXMK
LS0KCmNvbW1pdCBmMGViMzUxOGVhYTE5OTlhYzI1MzFlNGJkNGQ0YWM3NzRkMmJlMDI2CkF1dGhv
cjogTHVjYXMgVGFudXJlIDx0YW51cmVAbGludXguY29tPgoKYXJtNjQ6IGR0czogYW1sb2dpYzog
dDc6IGFkZCB0aGUgVVNCMyBQSFkKClRoaXMgY29tbWl0IGFkZHMgdGhlIFVTQjMvUENJZSBjb21i
byBQSFkgbm9kZSBmb3IgdGhlIEFtbG9naWMgVDcgU29DIGFuZAp3aXJlcyBpdCB0byB0aGUgdXNi
MCBjb250cm9sbGVyIHdpdGggYSAxMDAgTUh6IGFzc2lnbmVkIGNsb2NrIHJhdGUgb24KQ0xLSURf
UENJRV9QTEwuCgo+IGRpZmYgLS1naXQgYS9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvYW1s
b2dpYy10Ny5kdHNpIGIvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL2FtbG9naWMtdDcuZHRz
aQo+IGluZGV4IDI4Yzk4Y2UxMzUyNmQuLjFkMThkYjUyZmJkNDcgMTAwNjQ0Cj4gLS0tIGEvYXJj
aC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL2FtbG9naWMtdDcuZHRzaQo+ICsrKyBiL2FyY2gvYXJt
NjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxvZ2ljLXQ3LmR0c2kKClsgLi4uIF0KCj4gQEAgLTY3Miw2
ICs2NzMsMjAgQEAgdXNiMl9waHkxOiBwaHlAM2UwMDAgewo+ICAJCQkJI3BoeS1jZWxscyA9IDww
PjsKPiAgCQkJfTsKPiAgCj4gKwkJCXVzYjNfcGNpZV9waHk6IHBoeUA2MjAwMCB7Cj4gKwkJCQlj
b21wYXRpYmxlID0gImFtbG9naWMsdDctdXNiMy1wY2llLXBoeSI7Cj4gKwkJCQlyZWcgPSA8MHgw
IDB4NjIwMDAgMHgwIDB4MjAwMD4sCj4gKwkJCQkgICAgICA8MHgwIDB4M2EwODAgMHgwIDB4MjA+
Owo+ICsJCQkJY2xvY2tzID0gPCZwY2llIENMS0lEX1BDSUVfUExMPjsKPiArCQkJCWNsb2NrLW5h
bWVzID0gInJlZl9jbGsiOwo+ICsJCQkJcmVzZXRzID0gPCZyZXNldCBSRVNFVF9QQ0lFMV9QSFk+
LAo+ICsJCQkJCSA8JnJlc2V0IFJFU0VUX1BDSUUxX0FQQj47Cj4gKwkJCQlyZXNldC1uYW1lcyA9
ICJwaHkiLCAiYXBiIjsKPiArCQkJCWFzc2lnbmVkLWNsb2NrcyA9IDwmcGNpZSBDTEtJRF9QQ0lF
X1BMTD47Cj4gKwkJCQlhc3NpZ25lZC1jbG9jay1yYXRlcyA9IDwxMDAwMDAwMDA+OwoKW1NldmVy
aXR5OiBNZWRpdW1dCkNhbiBhc3NpZ25lZC1jbG9jay1yYXRlcyBjb25maWd1cmUgQ0xLSURfUENJ
RV9QTEwgdG8gMTAwIE1IeiB3aGVuCnQ3X3BjaWVfcGxsX2RjbyBkZWZpbmVzIG5laXRoZXIgYSB0
YWJsZSBub3IgYSByYW5nZT8KCkJlZm9yZSBwcm9iZSwgb2ZfY2xrX3NldF9kZWZhdWx0cygpIGNh
bGxzIGNsa19zZXRfcmF0ZSgpIG9uIENMS0lEX1BDSUVfUExMLApwcm9wYWdhdGluZyByYXRlIGRl
dGVybWluYXRpb24gdXAgdG8gdDdfcGNpZV9wbGxfZGNvIGluCmRyaXZlcnMvY2xrL21lc29uL3Q3
LXBsbC5jLiAgV2l0aCBib3RoIHBsbC0+dGFibGUgYW5kIHBsbC0+cmFuZ2UgTlVMTCwKbWVzb25f
Y2xrX2dldF9wbGxfZ2V0X2luZGV4KCkgcmV0dXJucyAtRUlOVkFMIGFuZCB0aGUgcmF0ZSByb3Vu
ZHMgdG8gMC4KCk9uIGEgY29sZCBib290IHdoZXJlIHRoZSBQTEwgc3RhcnRzIGF0IDAsIGNsa19z
ZXRfcmF0ZSgpIGV4aXRzIGVhcmx5IGFzIGEKbm8tb3AsIGxlYXZpbmcgdDdfcGNpZV9wbGxfb2Qg
dW5jb25maWd1cmVkIGFuZCBDQ0YgY2FjaGVkIHJhdGVzIHN0YWxlIGF0IDA7CmlmIHRoZSBib290
bG9hZGVyIGxlYXZlcyB0aGUgUExMIGF0IGEgbm9uLW1hdGNoaW5nIHJhdGUsIGNsa19zZXRfcmF0
ZSgpCnJldHVybnMgLUVJTlZBTCBhbmQgX19zZXRfY2xrX3JhdGVzKCkgbG9ncyBhbiBlcnJvciBh
dCBib290LgoKQWRkaW5nIGEgc2luZ2xlLWVudHJ5IHBsbF9wYXJhbXNfdGFibGUgd2l0aCBQTExf
UEFSQU1TKDIwMCwgMSkgdG8KdDdfcGNpZV9wbGxfZGNvLCBtYXRjaGluZyBnMTJhX3BjaWVfcGxs
X2RjbyBpbiBkcml2ZXJzL2Nsay9tZXNvbi9nMTJhLmMsCndvdWxkIGFsbG93IGFzc2lnbmVkLWNs
b2NrLXJhdGVzIHRvIHNldCB0aGUgY2xvY2sgcmF0ZS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDC
tyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTIxMDMwNTUuMTcwODYyLTEt
dGFudXJlQGxpbnV4LmNvbT9wYXJ0PTkKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LWFtbG9naWMK
