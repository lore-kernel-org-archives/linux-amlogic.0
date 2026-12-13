Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C136606A687
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SsuqCHcz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6oL70nw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vaaC9bo59NEWQtvRUeXo9NKbE9NymES1TXTNxJFu+90=; b=SsuqCHczRdRm1Q2FsS1PEwCqKk
	7OutfslMZV7lRZr0x3pA2ODF/H7PxuBWq+RgYLFsL/8BEqg/ur3W5LS2BkSSeFkyBwsmHUdPTZq2o
	Bw1Rhj6vmjk38ZoXDLQx+XLeZ3MggSbCbvG+7ojs/df0G+/k+xQYjlqtLWdWGVvaBI/SNDf0YcmPv
	eJKVFwFxM5TzBthCOoMJtiAV/MX7/4lmj/f4+W9bIpaE0KhDmTU9vm6wiecwCIg9RRUmkML6NUbsw
	phkZ2tNzT+0WZe+wPIcofuY5oN/AypReKF2nOyxOAFDy7y6mFjWveQsv5Ey1BKm/PSrFT7q/g0lE8
	u7mXwAPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgZE-00000004Ymg-1kz2;
	Sun, 13 Dec 2026 10:12:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgZD-00000004YmL-1IDA;
	Sun, 13 Dec 2026 10:12:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB11A4024D;
	Sun, 13 Dec 2026 10:12:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FE6C1F00936;
	Sun, 13 Dec 2026 10:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797156750;
	bh=9OjorjxI0fLQSFAP0JQgHfRNFEcbWeIO26A9RvlP6og=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y6oL70nwKLR4vUOqQvxbt7/pK379VX9ejBNI2sbeIOnNKVKBuWf1eI5EIlQzoB9tk
	 Q1mNKjX2VRQFzbqxRXxqmUGsKKbo1vrrh13TvsCnTFq368rXJZQExUxvw+CtciFefh
	 Cg9qL2FmD4cRASkFKcWV3azfxtf9Ay0CNBB2BHmaVlt6VVPYQmQozjyKj96/7Qry1W
	 +fee5rzMMgv0/adqSxVGj/SiT4ReSJFuM6czX1/0xsRu1VnbRqFtKAv2/Bckyfcjsz
	 d87oaBTwI55diCIN8K19b7Akx1XCmfa5KgcCRl4EiU7n2RRJHBWUHXBI7awLdWvFUk
	 xLFRBxSl68ENA==
Message-ID: <sashiko-outbox-266613@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-7-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-7-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:12:29 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBhbWxvZ2ljOiBw
aHlfbWVzb25fdDdfaGRtaV90eF9wb3dlcl9vZmYoKSBkb2VzIG5vdCBjbGVhcgogIENUUkwxCi0t
Cgpjb21taXQgZDk0ZmI0ZmVhMWJmYWM4MWU0YzU4Njk4MTc2MzcwMGRlMTI1ODI0YwpBdXRob3I6
IEx1Y2FzIFRhbnVyZSA8dGFudXJlQGxpbnV4LmNvbT4KCnBoeTogYW1sb2dpYzogYWRkIHRoZSBU
NyBIRE1JIFRYIFBIWSBkcml2ZXIKClRoaXMgY29tbWl0IGFkZHMgYSBnZW5lcmljIFBIWSBkcml2
ZXIgZm9yIHRoZSBBbWxvZ2ljIFQ3IEhETUkgVFggUEhZIHRvCnBvd2VyIHRoZSBUTURTIHRyYW5z
bWl0dGVyIG9uIGFuZCBvZmYuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9hbWxvZ2ljL3Bo
eS1tZXNvbi10Ny1oZG1pLXR4LmMgYi9kcml2ZXJzL3BoeS9hbWxvZ2ljL3BoeS1tZXNvbi10Ny1o
ZG1pLXR4LmMKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMDAwMDAuLjY4
NzgyM2FkYjk3ZTgKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvZHJpdmVycy9waHkvYW1sb2dpYy9w
aHktbWVzb24tdDctaGRtaS10eC5jCj4gQEAgLTAsMCArMSwxMzIgQEAKClsgLi4uIF0KCj4gK3N0
YXRpYyBpbnQgcGh5X21lc29uX3Q3X2hkbWlfdHhfcG93ZXJfb2ZmKHN0cnVjdCBwaHkgKnBoeSkK
PiArewo+ICsJc3RydWN0IHBoeV9tZXNvbl90N19oZG1pX3R4ICpwcml2ID0gcGh5X2dldF9kcnZk
YXRhKHBoeSk7Cj4gKwo+ICsJcmVnbWFwX3dyaXRlKHByaXYtPnJlZ21hcCwgVDdfSERNSV9QSFlf
Q1RSTDAsIDApOwo+ICsJcmVnbWFwX3dyaXRlKHByaXYtPnJlZ21hcCwgVDdfSERNSV9QSFlfQ1RS
TDMsIDApOwo+ICsJcmVnbWFwX3dyaXRlKHByaXYtPnJlZ21hcCwgVDdfSERNSV9QSFlfQ1RSTDUs
IDApOwo+ICsKPiArCXJldHVybiAwOwo+ICt9CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIHBo
eV9tZXNvbl90N19oZG1pX3R4X3Bvd2VyX29mZigpIGFsc28gY2xlYXIgVDdfSERNSV9QSFlfQ1RS
TDFfRU5BQkxFCmluIFQ3X0hETUlfUEhZX0NUUkwxPwoKcGh5X21lc29uX3Q3X2hkbWlfdHhfcG93
ZXJfb24oKSBsZWF2ZXMgVDdfSERNSV9QSFlfQ1RSTDFfRU5BQkxFIHNldC4KV2l0aG91dCBjbGVh
cmluZyBpdCBoZXJlLCBwaHlfcG93ZXJfb2ZmKCkgbGVhdmVzIHRoZSBQSFkgZGlnaXRhbCBjbG9j
aywKRklGTywgYW5kIEZJRk8gd3JpdGUgbG9naWMgYWN0aXZlIHdoaWxlIHRoZSBhbmFsb2cgcmVn
aXN0ZXJzIGFyZSB6ZXJvZWQuCgpJbiBkcml2ZXJzL2dwdS9kcm0vbWVzb24vbWVzb25fZHdfaGRt
aS5jLCBkd19oZG1pX3BoeV9kaXNhYmxlKCkgd3JpdGVzCmNudGwxX2luaXQgYmFjayB0byBISElf
SERNSV9QSFlfQ05UTDEgdG8gY2xlYXIgYml0cyAzOjAuICBXcml0aW5nClQ3X0hETUlfUEhZX0NU
UkwxX0NGR19PTiBvciAwIHRvIFQ3X0hETUlfUEhZX0NUUkwxIHdvdWxkIGNvbXBsZXRlIHRoZQp0
ZWFyZG93bi4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMv
cGF0Y2hzZXQvMjAyNjEyMTMxMDA0MjEuOTA3Nzk5LTEtdGFudXJlQGxpbnV4LmNvbT9wYXJ0PTYK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFt
bG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
