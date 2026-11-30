Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F386B606A31C
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 12:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oTDQSFJQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAwZC7vG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z2gPoFPbOOEIVgoz/ZLPzjKRGZCDmup+1WpSPIvkis8=; b=oTDQSFJQ6WIXiLLBaycGh2emN2
	Dk35tNiH3nz12ufEeWL7D0aAPkgcN/1YuJtPGzqOrdjyFa0p4MfPDO2+sZBH37//Fwo6zsGgxgvZg
	rrhocl/vuSbZ6mTJlcmws4aHIRpnrNUOgVahVVP8DaK2rdDXdFq1fW6UPWtgqOOpsLYNmTvODK8hP
	s/2Nxf8yrx/3kQ52hk4WcAupP4D8cE955a5fgeuc9cZaLk/uLmgeYq3/YSv1cy2uB+OxzSIdNSMUj
	6NdQN/jjcLZyMfDy1BfTzSW5SWDe+qT9yN6s5HCCdS9DsdD6dlUlXtzbTXSCFBYWSXm0bli1Cwxgq
	tYu8/3vQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY06m-00000004SVs-1Rvh;
	Mon, 30 Nov 2026 12:03:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY06l-00000004SVS-1LpN
	for linux-amlogic@lists.infradead.org;
	Mon, 30 Nov 2026 12:03:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CFD69406F1;
	Mon, 30 Nov 2026 12:03:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EF671F000C1;
	Mon, 30 Nov 2026 12:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796040226;
	bh=MLI/yt4LXKAccOGKgHQ3bNrySxQ67zXk+4Lm7a4k7QM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AAwZC7vGBB/pWQ4tVcyuklo6I56ZMj5HnvHTsAOFOqLWa6sAX9yidoSX5/iNM7cXA
	 CDrtjaFmAmg3RSt5VB4niICqiRCauEtQcUsJWqo5EWtFhQ8EjIpqamGxAHY9/KWn7T
	 yYSQDeuSzXSdK/Lj/6kw754ZzbSDOEPIrh3cPZMPn8Ntke1XCh2cjCNb/8XYcXZeO6
	 ND74EKnSBMRXsTX7iJlp6uG7lZZn8Ptb8ojEG87maekJGyoFZYiYIl3gRTbPiW8Z3o
	 l2uff5UQXkEyk6ViUfbl+F5B5NG631yz4MhVFkAwj8Zfc8Ysufz8QOK3xTrC9VN63Q
	 mEJ63dSWQDWbQ==
Message-ID: <sashiko-outbox-241012@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/3] dt-bindings: pwm: amlogic: Add new bindings for
 S6 S7 S7D
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261130-s6-s7-pwm-v5-1-396935d2987d@amlogic.com>
References: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
 <20261130-s6-s7-pwm-v5-1-396935d2987d@amlogic.com>
Date: Mon, 30 Nov 2026 12:03:45 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IHB3bTog
YW1sb2dpYzogcmVkdW5kYW50IHdvcmQgYmluZGluZ3MgaW4gY29tbWl0CiAgc3ViamVjdAotLQoK
Y29tbWl0IGRmZDViM2M4ZjZlZWFlNjBlMDlkZmFkNjhiNTZlMzhlNGI0YWVjMGQKQXV0aG9yOiBK
dW55aSBaaGFvIDxqdW55aS56aGFvQGFtbG9naWMuY29tPgoKZHQtYmluZGluZ3M6IHB3bTogYW1s
b2dpYzogQWRkIG5ldyBiaW5kaW5ncyBmb3IgUzYgUzcgUzdECgpUaGlzIGNvbW1pdCBhZGRzIEFt
bG9naWMgUzYsIFM3LCBhbmQgUzdEIFBXTSBjb21wYXRpYmxlIHN0cmluZ3MgYW5kIGNsb2NrCmNv
bnN0cmFpbnRzIHRvIHRoZSBBbWxvZ2ljIFBXTSBkZXZpY2UgdHJlZSBiaW5kaW5nIHNjaGVtYS4K
Cj4gZHQtYmluZGluZ3M6IHB3bTogYW1sb2dpYzogQWRkIG5ldyBiaW5kaW5ncyBmb3IgUzYgUzcg
UzdECgpbU2V2ZXJpdHk6IExvd10KVGhpcyBpc24ndCBhIGJ1ZywgYnV0IHRoZSBkdC1iaW5kaW5n
czogcHJlZml4IGFscmVhZHkgc3RhdGVzIHRoYXQgdGhlIHBhdGNoCmFkZHMgYSBiaW5kaW5nLCBz
byByZXBlYXRpbmcgImJpbmRpbmdzIiBpbiB0aGUgc3ViamVjdCBsaW5lIGlzIHJlZHVuZGFudAoo
Zm9yIGV4YW1wbGUsICJkdC1iaW5kaW5nczogcHdtOiBhbWxvZ2ljOiBBZGQgUzYsIFM3IGFuZCBT
N0QgUFdNIikuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8j
L3BhdGNoc2V0LzIwMjYxMTMwLXM2LXM3LXB3bS12NS0wLTM5NjkzNWQyOTg3ZEBhbWxvZ2ljLmNv
bT9wYXJ0PTEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFt
bG9naWMK
