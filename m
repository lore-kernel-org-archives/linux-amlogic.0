Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2817F606A323
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 11:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H0hgGx6X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsIQmcEP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LcIqvKiszKvzBDy7cmg9PMoPEGZtn9/kauTBhqROros=; b=H0hgGx6X/UmYeTLC/AAbmT89Qa
	zelsLyUS8mU1ifHSdowNaQkgOooBBC1cBHy1Ahenzy0/v/hjRwvt7dmpM3t7qgcFBtdsXgxBhbpd2
	5KL34p0p7kVtyml3dJx7xh/+cmjCjH7X8t5eTvfbbLhTQf1zOdiPOWGjGHH3vjBwJag1PJ6XrcL3S
	aQ+Whf1YFAvQtpT74bcpsfJciIZpckhQ4xB7ChPntfEQ/Jtaf/ODduu4bOTkRAf02u9TrH4viEzvy
	B99cGtm9VXZJoArm/Huk9Dqx5QcVP3U8eFlMbEVeOUeG9yagjgvOyfohELOI3rwgA0Afm7usGEPdU
	JlRQv0ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi8N-0000000BG7p-3mKo;
	Wed, 02 Dec 2026 11:04:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi8M-0000000BG7g-3kDM
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 11:04:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7E547407A4;
	Wed,  2 Dec 2026 11:04:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9C51F000C1;
	Wed,  2 Dec 2026 11:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796209462;
	bh=0hzYF7c73QW3tXcHlJslVT/tctCB1U1AXLRp3qttdlw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GsIQmcEPAAfDlfSFlCRRNCPIJ8BYsPLMqDzOgio57RerBGp2dgxfFOuKm7HaehHfz
	 dqZawX0+9cVffPsVHiB5qer9j9dnLwsTnSofijZJPv/TwQfkwieCeZjxulP7dR+CQi
	 hbv0Nnz7WBey0XkbPRuwW3iezelGFYHJyUOlRT1XxZLZNHPfZQTovFr70P23n44zSj
	 ouNg7+dBQNo5tRk6GVwgnFzY9l99R1oGMyOeSZm/UTFKkT/SeqJQ5ftqSCZDRPneGc
	 zjvspBa9Ih6UlPfrCOiDxbiMWnd3F9gS1UWxvJvyR6NGD326w1ao2BnCrTPydIv4FM
	 arp6dUEujh/Zg==
Message-ID: <sashiko-outbox-245557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 31/35] crypto: amlogic: clear algorithm pointers on
 unregister
To: "Jose Nieto" <jnieto.alaber@gmail.com>, "Corentin Labbe" <clabbe@baylibre.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Kevin Hilman" <khilman@baylibre.com>, "Jerome
 Brunet" <jbrunet@baylibre.com>, "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>
In-Reply-To: <20261202101036.116145-11-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-11-jnieto.alaber@gmail.com>
Date: Wed, 02 Dec 2026 11:04:21 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gY3J5cHRvOiBhbWxvZ2ljOiBt
aXNzaW5nIEZpeGVzOiB0cmFpbGVyIG9uIGJ1Zy1maXggY29tbWl0Ci0tCgpjb21taXQgN2I4MmFk
ZDViNGRmZDNmN2JmYmU0OWY3YjA1ZTkwZGVkYzQ3OTU5YwpBdXRob3I6IEpvc2UgTmlldG8gPGpu
aWV0by5hbGFiZXJAZ21haWwuY29tPgoKPiBjcnlwdG86IGFtbG9naWM6IGNsZWFyIGFsZ29yaXRo
bSBwb2ludGVycyBvbiB1bnJlZ2lzdGVyCj4KPiBtZXNvbl91bnJlZ2lzdGVyX2FsZ3MoKSBsZWZ0
IGFsZ3NbaV0ubWMgc2V0IGFmdGVyIHVucmVnaXN0ZXJpbmcuICBBcyB0aGUKPiBhbGdvcml0aG0g
dGVtcGxhdGVzIGFyZSBzdGF0aWMsIGEgbGF0ZXIgKHJlLSlwcm9iZSB0aGF0IGZhaWxzIHBhcnR3
YXkKPiB0aHJvdWdoIG1lc29uX3JlZ2lzdGVyX2FsZ3MoKSBjb3VsZCB1bnJlZ2lzdGVyIGVudHJp
ZXMgdGhhdCB3ZXJlIG5ldmVyCj4gcmVnaXN0ZXJlZCwgaGl0dGluZyBhIFdBUk5fT04oKSBpbiBj
cnlwdG9fdW5yZWdpc3Rlcl9hbGcoKS4gIENsZWFyCj4gYWxnc1tpXS5tYyBvbmNlIHRoZSBhbGdv
cml0aG0gaXMgdW5yZWdpc3RlcmVkLgo+Cj4gU2lnbmVkLW9mZi1ieTogSm9zZSBOaWV0byA8am5p
ZXRvLmFsYWJlckBnbWFpbC5jb20+CgpbU2V2ZXJpdHk6IExvd10KVGhpcyBmaXhlcyBhIGJ1ZyBw
cmVzZW50IHNpbmNlIHRoZSBkcml2ZXIgd2FzIGFkZGVkLiAgU2hvdWxkIGl0IGluY2x1ZGU6Cgog
IEZpeGVzOiA0OGZlNTgzZmU1NDEgKCJjcnlwdG86IGFtbG9naWMgLSBBZGQgY3J5cHRvIGFjY2Vs
ZXJhdG9yIGZvciBhbWxvZ2ljIEdYTCIpCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6
Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAyMTAwNzE0LjExNTQ2MC0xLWpuaWV0by5h
bGFiZXJAZ21haWwuY29tP3BhcnQ9MzEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LWFtbG9naWMK
