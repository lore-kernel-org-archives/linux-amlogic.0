Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37DC606A68B
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 12:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2H4+1Xuh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qdsj7LX+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/vQ+YygRPISPGiSH42r9VR7vzwv9diffy6MgDv2Om+E=; b=2H4+1Xuh2a5xBK6PgCIWo1MXGB
	siSzwC7y82sZ3FumfbJidlGg4T5tvMPpCNzu99YtjuA3z09WDNyeJcDs4TA6qdlH1Z19+yuMKrsyD
	73cjXG8tUt4OEfEnY66w7LSAV4bjpG0w+K3choOhxvGvlBxiPVVhlKrjKlrP7FBxQ3HoMn16X1TtY
	8+Xe7+I0mnHpxqBASlx8ZK0Rk0dd4OjJKrGWfFPXfRCOHpJWK30L3pWMNgD22Yz5xNoVS636R1xHf
	QrBqf4NQLq0C9znBXtULuypFmdeaRV3vl1mZlfie2rxF08MndMc09ADb/qaQdYeeyyhmdG1JWiLqu
	Zn3+GfIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9VD-00000002Any-0xwQ;
	Mon, 28 Dec 2026 12:06:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9VB-00000002Anl-1AS0
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 12:06:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D3331429C6;
	Mon, 28 Dec 2026 12:06:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 951D21F000D9;
	Mon, 28 Dec 2026 12:06:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459616;
	bh=DTrF47+XBY5Qkato81u622vtKLmVWKiU1wT/1clJH3s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qdsj7LX+jQOloQylVUAwRWXrNELfhVSfcKrk1qdKwCPkWzDgyGZtfByk1lEjkd9xj
	 ERf+HJjRt1x+OINQBHtKHltsWt0cGl4Y9zEW6WChn02cAjzP0WSBx9MXtW3APRQiDJ
	 VPvh/yW6oz3Ojrr6qIlhKjRfYp2kyyjeCSASQHhfPUBPELM+CXzh/3TOIZlhVtZxKn
	 bgG/fcDh0bbiNO1g9/lkzFyz0VP2d66adpB2VH7+5+a3JxSpbrVTax6l1kXu8uaq8K
	 ZCYRXLvGTQNyh7ejEUJ22+/zVMr5YtekgkNgKqUnK0vSVJ+pZ8/8wPR5M1/sUWauVs
	 UuxTYMziS4KNw==
Message-ID: <sashiko-outbox-290352@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: amlogic: add Magicsee C400 Plus
To: Josema <jomadeto@gmail.com>, linux-amlogic@lists.infradead.org
Cc: neil.armstrong@linaro.org
In-Reply-To: <20261228120030.816046-3-jomadeto@gmail.com>
References: <20261228120030.816046-1-jomadeto@gmail.com>
 <20261228120030.816046-3-jomadeto@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 12:06:56 +0000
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIGFybTY0OiBkdHM6IGFtbG9n
aWM6IHJlZHVuZGFudCBzZF9lbW1jX2Egb3ZlcnJpZGUgYW5kIGNvbW1pdAogIG1lc3NhZ2UgbWlz
bWF0Y2gKLSBbTG93XSBhcm02NDogZHRzOiBhbWxvZ2ljOiBtaXNzaW5nIFNQRFgtTGljZW5zZS1J
ZGVudGlmaWVyIGluIG5ldyBEVFMKICBmaWxlCi0tCgpjb21taXQgZGE3NzkyMDkwNzdhY2U3NDU3
ZjgwOGU3YWViZjkzNzljZjNmYWQwYwpBdXRob3I6IEpvc2VtYSA8am9tYWRldG9AZ21haWwuY29t
PgoKYXJtNjQ6IGR0czogYW1sb2dpYzogYWRkIE1hZ2ljc2VlIEM0MDAgUGx1cwoKVGhpcyBjb21t
aXQgYWRkcyB0aGUgZGV2aWNlIHRyZWUgZm9yIHRoZSBNYWdpY3NlZSBDNDAwIFBsdXMgVFYgYm94
IGFuZApob29rcyBpdCB1cCBpbiB0aGUgQW1sb2dpYyBhcm02NCBkdHMgTWFrZWZpbGUuCgo+IGRp
ZmYgLS1naXQgYS9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tZ3htLW1hZ2ljc2Vl
LWM0MDAtcGx1cy5kdHMgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tZ3htLW1h
Z2ljc2VlLWM0MDAtcGx1cy5kdHMKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAw
MDAwMDAwMDAuLjAyZDNlNGE0MWY1ZDgKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvYXJjaC9hcm02
NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLWd4bS1tYWdpY3NlZS1jNDAwLXBsdXMuZHRzCj4gQEAg
LTAsMCArMSw0NSBAQAo+ICsvZHRzLXYxLzsKCltTZXZlcml0eTogTG93XQpUaGlzIG5ldyBmaWxl
IGlzIG1pc3NpbmcgYW4gU1BEWC1MaWNlbnNlLUlkZW50aWZpZXIgaGVhZGVyIG9uIHRoZSBmaXJz
dApsaW5lIChzaWJsaW5nIGJvYXJkcyBpbiBhcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvIHVz
ZQovLyBTUERYLUxpY2Vuc2UtSWRlbnRpZmllcjogKEdQTC0yLjArIE9SIE1JVCkpLgoKWyAuLi4g
XQoKPiArJnNkX2VtbWNfYSB7Cj4gKwlzdGF0dXMgPSAib2theSI7Cj4gKwltYXgtZnJlcXVlbmN5
ID0gPDUwMDAwMDAwPjsKPiArfTsKPiArCj4gKyZzZF9lbW1jX2Igewo+ICsJc3RhdHVzID0gIm9r
YXkiOwoKW1NldmVyaXR5OiBMb3ddCklzIHRoaXMgJnNkX2VtbWNfYSBvdmVycmlkZSBuZWVkZWQ/
ICBUaGUgY29tbWl0IG1lc3NhZ2Ugc2F5cyB0aGUgcTIweApiYXNlIGRlZmF1bHRzIHRvIDEwMCBN
SHosIGJ1dCBtZXNvbi1neC1wMjN4LXEyMHguZHRzaSBhbHJlYWR5IHNldHMKc3RhdHVzID0gIm9r
YXkiIGFuZCBtYXgtZnJlcXVlbmN5ID0gPDUwMDAwMDAwPiBvbiAmc2RfZW1tY19hLCBhcyB3ZWxs
CmFzIHN0YXR1cyA9ICJva2F5IiBvbiAmc2RfZW1tY19iLgoKVW5sZXNzIGEgZGlmZmVyZW50IGZy
ZXF1ZW5jeSBvciBTRElPIHNldHRpbmcgaXMgaW50ZW5kZWQsIHRoZSAmc2RfZW1tY19hCmJsb2Nr
LCB0aGUgZHVwbGljYXRlIHN0YXR1cyBpbiAmc2RfZW1tY19iLCBhbmQgdGhlIDEwMCBNSHogY2xh
aW0gaW4gdGhlCmNvbW1pdCBtZXNzYWdlIGNhbiBiZSBkcm9wcGVkLgoKLS0gClNhc2hpa28gQUkg
cmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyODEyMDAzMC44
MTYwNDYtMS1qb21hZGV0b0BnbWFpbC5jb20/cGFydD0zCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51
eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
