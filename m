Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DEF606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 09:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NOtTrblJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDsCeV+O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:References:In-Reply-To:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wHFzKltXYhB5Q5pfn41/wqwUtVJyeBtZJe4oA89poCo=; b=NOtTrblJiuPcfQYaFofI2AwfZo
	pYb+PDYvJUapfkv8oDSTIHmCAXyQrn4b5JnZ0emHYgQioBeuhDkYLo0ZK5TevgDBwfuCwLNzR+giY
	pjNTSihAH6I5d/FeFtTquLIbLYHDKM8HNIGSvZKe3mEZ2a1cna1Y/fffobIaZxZPijwpPrHvoXov0
	unzJSJ3jyJmlchoSKxEMsmyNhoyQJKMH8f0YJjAddWos71aO5Gu4Xew08nH7z06VoyUueZL5pVsTa
	MWAAut3RETDkpYBhp9UEDDVGshjUx/2yZTB1aeg4HS3SxZ2NyQrzUuEglMzS9pdZU8UchXZG/CB6c
	5B7Hg6yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvsd-0000000ADTo-0U8g;
	Tue, 22 Dec 2026 09:09:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvrE-0000000ACPY-4ADL;
	Tue, 22 Dec 2026 09:08:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6F09F61FBD;
	Tue, 22 Dec 2026 09:08:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930512;
	b=rAixXgcVi4FPeXAj/PXOG/8Ay3dvnPjWefw7z824npSPMilwv8b52oYXtVOJ8Yr01ATF
	 7txoTl+Yc+0Oa5YzaOgQ+SrwsN/nHA7AQLkEake8jecN0Ua6vgki32Rq3MIEVFKACww9u
	 L+hrdEfNC5jLZaqHi3gsEhiH9LrHKwPPwmilzsxTlWnZbPruMzgBlMHpnSAJ+lcaNz+Sk
	 BR9hwMd89+Ak3RISQuiD4F2qh1e8RmftSZ6p4EgLmSDfSSAgH1lSNTJaqF7h0p0T/LNCV
	 5YHNAxqxk0R0hqSQlAAvxQ9CAkdnKn9SjqNXGzYAL/sAREgqLWya3yXO7J9Mc81FACA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930512;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:In-Reply-To:References:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1eN6SiGIrUQN/Ds1EIV/J/phghBWo6fmFXK7DdmjE2E=;
	b=Tuw7iD4umbkim8tGtKF4QFDDFCvlmnLPc0S3xXRirVWQGHH/sr44yK4TOxgJTAkSmeNN
	 kAq/R+F1T2fn3EMz/8h2mcIVT+cdzjzeQYjGWtzUxk61iAk7B/pi8HAER4CzREqW5TYZ6
	 lbFHppLJAv+HsgD0a53z4sBkhay2FBqqHyL26qMthNbDVQMS64cz57BsW74Dkz+Yssh/8
	 /pHTJtg6ZOm8tlu8V0oiD6Mh/0a7Sh/+VxU5f5wb+eaknS3DKus29z+24uiRYa4aIAxTi
	 wjSfGJSnvWrN7niQb3qhcO0BFbRzv6cnaosvrPsLWP7tkk+sQHj69OuXeRfTul3T95A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9DFC91F000E4;
	Tue, 22 Dec 2026 09:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930512;
	bh=1eN6SiGIrUQN/Ds1EIV/J/phghBWo6fmFXK7DdmjE2E=;
	h=From:Date:Subject:In-Reply-To:References:To:Cc:Reply-To;
	b=TDsCeV+O3Nfe4ylu6x6FNUM32c5WGbtoRlQUuR8fXXvZMfqR70qb5PzlFWJDMYcc1
	 ZJp7BSgjXGgmh7n+hEZEjeGfqpCInp6KnWjqHlCsNVqhuAeZIif5emjk1Tc4pcL0Ej
	 ZQggXpeNqK/2lGpSiIJ1FhDoXTsw/+0vi28Mcsdq05ZDn+ZYxWy6Dezr6vsKgKC1Yf
	 dCEkKg5WIvY8GLHsy66GRzs7Rk1MADRDGbufAowZTyvRy4rPT3low9g92zg6uoyXNs
	 oKpU08O0tpbqBaRdxrTvj8xSaraqvZ2lIiIV6jWSfc5SCfsYgd4DyuPxWCe9mxP18T
	 7S5RyF26qhQEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2A598566C5;
	Tue, 22 Dec 2026 09:08:31 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:08:28 +0000
Subject: [PATCH v2] dt-bindings: iio: adc: amlogic,meson-saradc: Add
 Amlogic SC2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-sc2-saradc-v2-1-4ed21f1f5039@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAs+KmsC/22OQQ6CMBBFr0K6dkw7IaCuvIdhMR2mUCNgWiQYw
 t2lsHX5Jv+/P4uKErxEdcsWFWTy0Q/9BnjKFLfUNwK+3lihxsIgGoiMEClQzeCslKIvV8bCqa3
 wDuL8vMse1cHxY5/CYzKkhKUoYAP13KZTctkceplHOAZMmWKtj+MQvvtTk0m6v/uTAQMuz5HEW
 taa7k1H/nXmoVPVuq4/xn4H090AAAA=
X-Change-ID: 20261221-sc2-saradc-fbe7e089c26f
In-Reply-To: <20261221-sc2-saradc-v1-1-f442aebbc00a@gmail.com>
References: <20261221-sc2-saradc-v1-1-f442aebbc00a@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Nick Xie <nick@khadas.com>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930511; l=2453;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=96IQK8RKa1tD1MH6N8LNvC1X4wiiJT/xf5T549v4GTU=;
 b=I47MznOXIia5ggEWL4q9QK2YWjVFNMxZ6ASIpussWEA3JriZ6LiU95C1MOJSthqmzuz2s/xG7
 +4zE4KLkHxfC15fWe88tzjBEMHJFaQouEKfchtuamn5SYwLHp+MowB/
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: msingh2127@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogTWF5YW5rIFJhdXQgPG1zaW5naDIxMjdAZ21haWwuY29tPgoKVGhlIFNBUiBBREMgb24g
dGhlIEFtbG9naWMgU0MyIChTOTA1WDQpIGhhcyB0aGUgc2FtZSBwcm9ncmFtbWluZyBtb2RlbAph
cyBvbiBHMTJBIGFuZCBTNC4gRG9jdW1lbnQgYW1sb2dpYyxzYzItc2FyYWRjIHdpdGgKYW1sb2dp
YyxtZXNvbi1nMTJhLXNhcmFkYyBhcyB0aGUgZmFsbGJhY2ssIGFzIGZvciBTNC4KClNpZ25lZC1v
ZmYtYnk6IE1heWFuayBSYXV0IDxtc2luZ2gyMTI3QGdtYWlsLmNvbT4KLS0tClRlc3Rpbmc6IEJv
b3RlZCB0aGUgY29tYmluZWQgU0MyIHNlcmllcyBvbiBuZXh0LTIwMjYxMjE3IG9uIGEgSmlvCkpN
U0MyMDBBLiBVbnVzZWQgY2xvY2sgYW5kIHBvd2VyIGRvbWFpbiBzaHV0ZG93biB3ZXJlIGRpc2Fi
bGVkLgpUaGUgSmlvIEpNU0MyMDBBIGxlYXZlcyB0aGUgU0FSIEFEQyBkaXNhYmxlZC4gQURDIGNv
bnZlcnNpb25zIHdlcmUKbm90IHRlc3RlZC4KClRvb2wgdXNlOiBDbGF1ZGUgKEFudGhyb3BpYykg
YW5kIEdQVCAoT3BlbkFJKSBhc3Npc3RlZCB3aXRoIHBvcnRpbmcsCnJldmlldywgYnVpbGRzLCBo
YXJkd2FyZSB0ZXN0cyBhbmQgZHJhZnRpbmcgdGhlIHN1Ym1pc3Npb24uCi0tLQpDaGFuZ2VzIGlu
IHYyOgotIFN0YXRlIHRoYXQgdGhlIHByb2dyYW1taW5nIG1vZGVsIG1hdGNoZXMgRzEyQSBhbmQg
UzQgaW5zdGVhZCBvZgogIGNpdGluZyB0aGUgdmVuZG9yIGRldmljZSB0cmVlLCBhbmQgZHJvcCB0
aGUgTGluayAoQ29ub3IpLgotIExpbmsgdG8gdjE6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3Iv
MjAyNjEyMjEtc2MyLXNhcmFkYy12MS0xLWY0NDJhZWJiYzAwYUBnbWFpbC5jb20KClRvOiBKb25h
dGhhbiBDYW1lcm9uIDxqaWMyM0BrZXJuZWwub3JnPgpUbzogRGF2aWQgTGVjaG5lciA8ZGxlY2hu
ZXJAYmF5bGlicmUuY29tPgpUbzogTnVubyBTw6EgPG51bm8uc2FAYW5hbG9nLmNvbT4KVG86IEFu
ZHkgU2hldmNoZW5rbyA8YW5keUBrZXJuZWwub3JnPgpUbzogUm9iIEhlcnJpbmcgPHJvYmhAa2Vy
bmVsLm9yZz4KVG86IEtyenlzenRvZiBLb3psb3dza2kgPGtyemsrZHRAa2VybmVsLm9yZz4KVG86
IENvbm9yIERvb2xleSA8Y29ub3IrZHRAa2VybmVsLm9yZz4KVG86IE5laWwgQXJtc3Ryb25nIDxu
ZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPgpUbzogS2V2aW4gSGlsbWFuIDxraGlsbWFuQGJheWxp
YnJlLmNvbT4KVG86IEplcm9tZSBCcnVuZXQgPGpicnVuZXRAYmF5bGlicmUuY29tPgpUbzogTWFy
dGluIEJsdW1lbnN0aW5nbCA8bWFydGluLmJsdW1lbnN0aW5nbEBnb29nbGVtYWlsLmNvbT4KQ2M6
IGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmcKQ2M6IGRldmljZXRyZWVAdmdlci5rZXJuZWwub3Jn
CkNjOiBsaW51eC1hcm0ta2VybmVsQGxpc3RzLmluZnJhZGVhZC5vcmcKQ2M6IGxpbnV4LWFtbG9n
aWNAbGlzdHMuaW5mcmFkZWFkLm9yZwotLS0KIERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5k
aW5ncy9paW8vYWRjL2FtbG9naWMsbWVzb24tc2FyYWRjLnlhbWwgfCA0ICsrKy0KIDEgZmlsZSBj
aGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvaWlvL2FkYy9hbWxvZ2ljLG1lc29uLXNhcmFk
Yy55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2lpby9hZGMvYW1sb2dp
YyxtZXNvbi1zYXJhZGMueWFtbAppbmRleCA1MzUyMTNiYTBjNWUuLjg2MzE0NmE5ODE1NSAxMDA2
NDQKLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2lpby9hZGMvYW1sb2dp
YyxtZXNvbi1zYXJhZGMueWFtbAorKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGlu
Z3MvaWlvL2FkYy9hbWxvZ2ljLG1lc29uLXNhcmFkYy55YW1sCkBAIC0zMCw3ICszMCw5IEBAIHBy
b3BlcnRpZXM6CiAgICAgICAgICAgIyBVc2FnZSBvZiB0aGlzIGdlbmVyaWMgZmFsbGJhY2sgaXMg
bm90IGFsbG93ZWQgZm9yIG5ldyBkZXZpY2VzCiAgICAgICAgICAgLSBjb25zdDogYW1sb2dpYyxt
ZXNvbi1zYXJhZGMKICAgICAgIC0gaXRlbXM6Ci0gICAgICAgICAgLSBjb25zdDogYW1sb2dpYyxt
ZXNvbi1zNC1zYXJhZGMKKyAgICAgICAgICAtIGVudW06CisgICAgICAgICAgICAgIC0gYW1sb2dp
YyxtZXNvbi1zNC1zYXJhZGMKKyAgICAgICAgICAgICAgLSBhbWxvZ2ljLHNjMi1zYXJhZGMKICAg
ICAgICAgICAtIGNvbnN0OiBhbWxvZ2ljLG1lc29uLWcxMmEtc2FyYWRjCiAKICAgcmVnOgoKLS0t
CmJhc2UtY29tbWl0OiA0ZWM2YmM4MGNjZTE1MzRmZTAyYWQxMGYwMzFhNDc5NTJiN2FmZmE3CmNo
YW5nZS1pZDogMjAyNjEyMjEtc2MyLXNhcmFkYy1mYmU3ZTA4OWMyNmYKCkJlc3QgcmVnYXJkcywK
LS0gIApNYXlhbmsgUmF1dCA8bXNpbmdoMjEyN0BnbWFpbC5jb20+CgoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBs
aXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
