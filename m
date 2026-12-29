Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA73606A31F
	for <linux-amlogic@archiver.kernel.org>; Tue, 29 Dec 2026 19:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hxbH5JHJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJu9shLN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fkYuYp1hHeTvclpp95RSlc/w3fpgi1MDQvfpxXfXZ9w=; b=hxbH5JHJ89Z2wvTdyaGxNqlitn
	CMfOcvczeyXvSuSusupiKnNsV17nHFcbEEQc0LWxB2hGhW4U4oN2gDwzmX3oINj19N8GeYF99rqPh
	z1ODWvRpS7L+/W5Qb/9YZZVMeeStilQgE9LvYUpwhBSjuNyff2D4QzJyj1JiADHcGASicDubXw6z2
	4NkT9zmRKCevUGA1xmUkNh4y5I6+Ft62i4Tj9bcquIDvH6ziu6dvRVRWknVTlO/QggpE4EOEBCZIm
	Wr72p9RfR6mYq8AidILipX8pZFZV3EVHLUB1ujbHfPgKyzxOxRIT5SPkXFMigtNHauUF+LJwC1d2W
	3QQuhEkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidCT-00000004V1v-3D47;
	Tue, 29 Dec 2026 19:49:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidCS-00000004V1l-46pH
	for linux-amlogic@lists.infradead.org;
	Tue, 29 Dec 2026 19:49:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E78D361811;
	Tue, 29 Dec 2026 19:49:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62A401F000D9;
	Tue, 29 Dec 2026 19:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798573775;
	bh=Laa1nK/IR1I22kdUyPIAyBL1KW915SKeWMrYQBwenbs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NJu9shLNPS7zGLpCT0i38dvSdsg1fU3X9V6g57jvVGeppimCPazQjLYXb15IAa4Xn
	 OWAzHf1MPB/XbNkBS2lsUzr6xWlsHuNjx/K1HD2QPHkaev9O1jHqFdgX9CGUR7jyQi
	 1GKMJUC6lqk2IWmUEJr9HlYc/yYZSVIu4DjvtuO/RiBLW6rAlHxshXKLtc0PuI+Rg5
	 /mEFa+wi/6FaeqtBC3g760LFkS5kIngfQh/Bh5dUx1qPwiWq5KLjWYOF4ENRAQNu7v
	 l7BAiRI+Bq8HzQTZb3iazDG57EF41QHZy6bq59E3Z7RG++5Kqr3cdnkuWREh2J8+wk
	 eA7GrZYm5Lgmw==
Message-ID: <sashiko-outbox-292028@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: amlogic: khadas-vim3: mark the Ethernet PHY
 as a wakeup source
To: "Jose Nieto" <jnieto.alaber@gmail.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261229194249.270488-1-jnieto.alaber@gmail.com>
References: <20261229194249.270488-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 19:49:34 +0000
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gYXJtNjQ6IGR0czogYW1sb2dp
YzogY29tbWl0IG1lc3NhZ2UgZmFsc2VseSBjaXRlcyBPZHJvaWQtTjIvSEM0CiAgUEhZIHdha2V1
cAotLQoKY29tbWl0IDJmZTNkNzAyOGQ4ODhiZDY4YzE2OTJlNGQ5OWVmMzEzYzA2YWI1YWUKQXV0
aG9yOiBKb3NlIE5pZXRvIDxqbmlldG8uYWxhYmVyQGdtYWlsLmNvbT4KCmFybTY0OiBkdHM6IGFt
bG9naWM6IGtoYWRhcy12aW0zOiBtYXJrIHRoZSBFdGhlcm5ldCBQSFkgYXMgYSB3YWtldXAgc291
cmNlCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSB3YWtldXAtc291cmNlIHByb3BlcnR5IHRvIHRoZSBl
eHRlcm5hbCBFdGhlcm5ldCBQSFkKbm9kZSBpbiBtZXNvbi1raGFkYXMtdmltMy5kdHNpIHNvIHRo
ZSBLaGFkYXMgVklNMyBjYW4gd2FrZSBmcm9tCnN1c3BlbmQtdG8taWRsZSBvbiBhIFdha2Utb24t
TEFOIG1hZ2ljIHBhY2tldC4KCj4gVGhlIEtoYWRhcyBWSU0zIHVzZXMgYSBSZWFsdGVrIFJUTDgy
MTFGIEV0aGVybmV0IFBIWSB3aG9zZSBpbnRlcnJ1cHQgaXMKPiByb3V0ZWQgdG8gR1BJT1pfMTQu
ICBNYXJrIHRoZSBQSFkgYXMgYSB3YWtldXAgc291cmNlIHNvIGl0IGNhbiB3YWtlIHRoZQo+IHN5
c3RlbSBmcm9tIHN1c3BlbmQtdG8taWRsZSBvbiBhIFdha2Utb24tTEFOIG1hZ2ljIHBhY2tldCwg
bWF0Y2hpbmcgb3RoZXIKPiBBbWxvZ2ljIGJvYXJkcyAoZS5nLiBPZHJvaWQtTjIsIE9kcm9pZC1I
QzQpLgoKW1NldmVyaXR5OiBMb3ddCklzIHRoZSBjb21wYXJpc29uIHRvIE9kcm9pZC1OMiBhbmQg
T2Ryb2lkLUhDNCBhY2N1cmF0ZT8KCk5laXRoZXIgZXh0ZXJuYWxfcGh5IGluIG1lc29uLWcxMmIt
b2Ryb2lkLW4yLmR0c2kgbm9yIGV4dGVybmFsX3BoeSBpbgptZXNvbi1zbTEtb2Ryb2lkLmR0c2kg
KGluY2x1ZGVkIGJ5IG1lc29uLXNtMS1vZHJvaWQtaGM0LmR0cykgc2V0cwp3YWtldXAtc291cmNl
LiAgQWNyb3NzIHRoZSBleGlzdGluZyBBbWxvZ2ljIERUUyBmaWxlcywgd2FrZXVwLXNvdXJjZSBp
cwpvbmx5IHNldCBvbiBydGNANTEgbm9kZXMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0
cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjI5MTk0MjQ5LjI3MDQ4OC0xLWpuaWV0
by5hbGFiZXJAZ21haWwuY29tP3BhcnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dp
Y0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtYW1sb2dpYwo=
