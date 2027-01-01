Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41F5606A31F
	for <linux-amlogic@archiver.kernel.org>; Fri,  1 Jan 2027 17:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E77+WUp3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vJ6vAOXN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S3DG3J07Sfgmu1hizjdn7xikDjJ+P72ZAFGaZ0qhfls=; b=E77+WUp3OISb9k4Iiecl92ZUzk
	IxR6v6KdcQj5C7awSsrhPQlHP3C82Jew3Pynm4T8a4UOdM2W1HQExPU473jBUe2N8CUsdycT5SB0o
	3vuu3UOJf0Cc0YQEXRyjf5tVF4N0zrZhhfsWqqf6KA6gpWY/StoRJHiwHplT1VXghZ31pW0WWAVX4
	MSzCdz1yKEaz2Rx498fSc2zlpmucCBbhvbee5DUuaaHP4iGlTubu9URiTT1E6OLKaVycrbB/eDh6t
	MyAnG5p8FeI7ewxLpgfn4NyomRjiiw0/1nEypDK9sT2OtgY3+49O6LJH1Pla2+o0BAoDwNjcGTyw6
	H2BuZq9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgkP-00000001kCF-0EZH;
	Fri, 01 Jan 2027 17:49:01 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjL-00000001jVa-3EJa
	for linux-amlogic@lists.infradead.org;
	Fri, 01 Jan 2027 17:48:22 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso53888995e9.2
        for <linux-amlogic@lists.infradead.org>; Fri, 01 Jan 2027 09:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825653; x=1799430453; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0HxnedjbfEhGiI75IvOo1mdJwQjybRMqXh92wkaMtys=;
        b=vJ6vAOXNA95eKFezenD/yldCaenQvRXJXQ2FIcnVNby8o9RtsLiySSzEcKa/Kuyptv
         rqiavLhfW4gjg3Pt56KruYD5Zzo0pKK5WgysFxjyvbJbMF7qLk4xxSgMwSd8lfoz73ID
         +TKufVyeyhNuGiP9FgvxXiEX5sfqoIb847csNPQgKyoNo02i82yY0Fp5rRhAU14HRqgN
         1VhJlaoHOrymRh9/ZAPbScuWeCCR4FcVyyDrZWL5Vt+avQGky986kGpWbvpIEEEuBE0h
         pUA2H+9fn/2qHj3GD+izPxr76MIibPfo0Pen6Rw7x6PTBdQMaEj2bjWplZUY+jcw9pbv
         WCMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825653; x=1799430453;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HxnedjbfEhGiI75IvOo1mdJwQjybRMqXh92wkaMtys=;
        b=Jb8WLfe4L6ysVauBqiv5tqlOri9Jq/z2IKL9fpBZdI3NuM3vI7+JEDMrVdWbxvIobp
         eL9zV72VmNNDyyKfak2eLmHhELgWNuhSMN7QMGBiqOkLKs4Gy9OSA+HzO3gPcZf/iw8h
         yjVuSKzv2aMyxODPX4wwj9GSRaFkN010pq3I39/pitv76Z+V2skfEm8ObpJ8cICJL0gA
         YiJIdT2b+l72dV/o7C3ay6TDUBLLMY7uGwJk8w8FbK8hBqzS8QkHoqFC46izWt/PK38+
         OUB2L1duRp3eW6F3ud65EaZb0um5AJg8pwsc++FYAUYKpWNqxD4qRoEInfYxEy3I5gYv
         odGQ==
X-Forwarded-Encrypted: i=1; AL+hErHJg4amJgJfJTDv1wFuvw+jrWCM7Fe3afIdhV1uhBqXLs2vSRDQl+jNwn/ujWkq7jcVRKva//VTSWuZqDHi@lists.infradead.org
X-Gm-Message-State: AB4q+uHFXJKnSiMIeNUDB5M1Kn9XUnkNar6j0alULDIEsbaqJEIZGrTP
	/HAjxC3pDmWGs9dZoOZGOktYaIwhKepXj7EPXynPLWdPf1WufqkyT+gZ
X-Gm-Gg: AZFdTZcNzxFeYIdhnsHw4jBI7Pa5d4gcgvKp5PTjS7pwvedzJLwKEbNI+3CVSBCc0xy
	27cS4DiuI/BFnPoxQUP1etkBRy81se8JNdnuVg27UufJXNWG/9Opaynhb1awPSkCuSoVvxeS1GN
	l9/EtBxRPYBBm+skfAKAZrzBTMwFKH8IdzGJtUY+j1CC4LM9hG5przLPWtB//eqZqMBMKbbwV1z
	3YoCOHO7fEIXwoK82jO5CvW61WykDusMrKy42JGUV/wsPHqERb1bAzYS4DtFQYMrbs5vYkNvLFy
	8k+eFpO9SaCk0rI00RSWRqisyrzpYSDaEWF7IWoCZVlUkhb9JZqMfVgcD3idmQzXy0zxkE2PpNu
	IUMClWicsYa72IrRnP9jI1S6ZLjx8RTLK61csntNVfphJ9amEyORBzppIVYSKnM+RSOWj+/rCai
	TAuukD84MW8JoiqFMvwrFRtYoJ+OJbnpSBx7DWtariOQDwX2iYhgtCV1XbKQFOMAFQlQjm+ciVI
	dGmD0UjAoVElF1g4+xTBVd1hYPaGClapCLs6VSv25Yi35OgvkJQdbdKuCzl3WUWVkOarULpIOcf
	i5VjXEQXcHUcjecWb4imKi88rVmPdMDUCo077wfdXMLun799YhZEcZwKWSftBQNGESA8dYqCjyI
	Tz3AR8FT6PAo2WtB6OP8=
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bdcf8beb35mr516137205e9.10.1798825653305;
        Fri, 01 Jan 2027 09:47:33 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:32 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 02/10] media: meson: vdec: vp9: do not deadlock when the buffers already fit
Date: Fri,  1 Jan 2027 18:46:51 +0100
Message-ID: <20270101174659.883-3-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_094805_786603_5C197E99 
X-CRM114-Status: GOOD (  16.48  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Cc: neil.armstrong@linaro.org, nicolas.dufresne@collabora.com, martin.blumenstingl@googlemail.com, khilman@baylibre.com, linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org, doruk@0sec.ai, gregkh@linuxfoundation.org, linux-amlogic@lists.infradead.org, mchehab@kernel.org, sancelot88@gmail.com, linux-arm-kernel@lists.infradead.org, jbrunet@baylibre.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Y29kZWNfdnA5X3RocmVhZGVkX2lzcigpIGNhbGxzIGFtdmRlY19zcmNfY2hhbmdlKCkgd2l0aCB2
cDktPmxvY2sgaGVsZC4gSWYKdGhlIENBUFRVUkUgcXVldWUgYWxyZWFkeSBzdHJlYW1zIHdpdGgg
YnVmZmVycyB0aGF0IGZpdCwgdGhhdCBmdW5jdGlvbgpjYWxscyB0aGUgcmVzdW1lIG9wIGF0IG9u
Y2UsIHdoaWNoIHRha2VzIHRoZSBzYW1lIGxvY2s6IHRoZSBJUlEgdGhyZWFkCndhaXRzIGZvciBp
dHNlbGYsIGFuZCBubyBwaWN0dXJlIGlzIGRlY29kZWQuCgpOb3RlIHRoYXQgdGhlIHJlc3VtZSB3
YXMgYXNrZWQgZm9yLCBhbmQgZG8gaXQgYXQgdGhlIGVuZCBvZiB0aGUgc291cmNlCmNoYW5nZSwg
b25jZSB0aGUgcHJldmlvdXMgZnJhbWVzIGFyZSBjbGVhbmVkIHVwLgoKVGhlIGFuYWx5c2lzLCB0
aGUgcGF0Y2ggYW5kIHRoaXMgdGV4dCB3ZXJlIHdyaXR0ZW4gd2l0aCBhbiBBSSBhc3Npc3RhbnQK
KENsYXVkZSBDb2RlKS4KCkZpeGVzOiAwMGM0MzA4OGFhNjggKCJtZWRpYTogbWVzb246IHZkZWM6
IGFkZCBWUDkgZGVjb2RlciBzdXBwb3J0IikKU2lnbmVkLW9mZi1ieTogU3TDqXBoYW5lIEFOQ0VM
T1QgPHNhbmNlbG90ODhAZ21haWwuY29tPgotLS0KIGRyaXZlcnMvc3RhZ2luZy9tZWRpYS9tZXNv
bi92ZGVjL2NvZGVjX3ZwOS5jIHwgMjkgKysrKysrKysrKysrKysrKysrLS0KIDEgZmlsZSBjaGFu
Z2VkLCAyNiBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RyaXZl
cnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL2NvZGVjX3ZwOS5jIGIvZHJpdmVycy9zdGFnaW5n
L21lZGlhL21lc29uL3ZkZWMvY29kZWNfdnA5LmMKaW5kZXggMjYzNzQ0ZjVkLi5kZTdjY2ZiMjcg
MTAwNjQ0Ci0tLSBhL2RyaXZlcnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL2NvZGVjX3ZwOS5j
CisrKyBiL2RyaXZlcnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL2NvZGVjX3ZwOS5jCkBAIC00
MzgsNiArNDM4LDEwIEBAIHN0cnVjdCBjb2RlY192cDkgewogCS8qIFZQOSBjb250ZXh0IGxvY2sg
Ki8KIAlzdHJ1Y3QgbXV0ZXggbG9jazsKIAorCS8qIFNldCB3aGlsZSB0aGUgSVJRIHRocmVhZCwg
d2hpY2ggaG9sZHMgdGhlIGxvY2ssIHJlcG9ydHMgYSBjaGFuZ2UgKi8KKwlzdHJ1Y3QgdGFza19z
dHJ1Y3QgKnNyY19jaGFuZ2VfdGFzazsKKwlib29sIHJlc3VtZV9ub3c7CisKIAkvKiBDb21tb24g
cGFydCB3aXRoIHRoZSBIRVZDIGRlY29kZXIgKi8KIAlzdHJ1Y3QgY29kZWNfaGV2Y19jb21tb24g
Y29tbW9uOwogCkBAIC0xMzU5LDEzICsxMzYzLDEzIEBAIHN0YXRpYyB2b2lkIGNvZGVjX3ZwOV9w
cm9jZXNzX2xmKHN0cnVjdCBjb2RlY192cDkgKnZwOSkKIAkJCQk6IChwYXJhbS0+cC5zZWdfbGZf
aW5mb1tpXSAmIDB4M2YpOwogfQogCi1zdGF0aWMgdm9pZCBjb2RlY192cDlfcmVzdW1lKHN0cnVj
dCBhbXZkZWNfc2Vzc2lvbiAqc2VzcykKK3N0YXRpYyB2b2lkIGNvZGVjX3ZwOV9kb19yZXN1bWUo
c3RydWN0IGFtdmRlY19zZXNzaW9uICpzZXNzKQogewogCXN0cnVjdCBjb2RlY192cDkgKnZwOSA9
IHNlc3MtPnByaXY7CiAKLQltdXRleF9sb2NrKCZ2cDktPmxvY2spOworCWxvY2tkZXBfYXNzZXJ0
X2hlbGQoJnZwOS0+bG9jayk7CisKIAlpZiAoY29kZWNfaGV2Y19zZXR1cF9idWZmZXJzKHNlc3Ms
ICZ2cDktPmNvbW1vbiwgdnA5LT5pc18xMGJpdCkpIHsKLQkJbXV0ZXhfdW5sb2NrKCZ2cDktPmxv
Y2spOwogCQlhbXZkZWNfYWJvcnQoc2Vzcyk7CiAJCXJldHVybjsKIAl9CkBAIC0xMzc0LDcgKzEz
NzgsMjAgQEAgc3RhdGljIHZvaWQgY29kZWNfdnA5X3Jlc3VtZShzdHJ1Y3QgYW12ZGVjX3Nlc3Np
b24gKnNlc3MpCiAJY29kZWNfaGV2Y19zZXR1cF9kZWNvZGVfaGVhZChzZXNzLCB2cDktPmlzXzEw
Yml0KTsKIAljb2RlY192cDlfcHJvY2Vzc19sZih2cDkpOwogCWNvZGVjX3ZwOV9wcm9jZXNzX2Zy
YW1lKHNlc3MpOworfQorCitzdGF0aWMgdm9pZCBjb2RlY192cDlfcmVzdW1lKHN0cnVjdCBhbXZk
ZWNfc2Vzc2lvbiAqc2VzcykKK3sKKwlzdHJ1Y3QgY29kZWNfdnA5ICp2cDkgPSBzZXNzLT5wcml2
OwogCisJLyogQ2FsbGVkIGJhY2sgYnkgb3VyIG93biBhbXZkZWNfc3JjX2NoYW5nZSgpOiBmaW5p
c2ggdGhlcmUgZmlyc3QgKi8KKwlpZiAoUkVBRF9PTkNFKHZwOS0+c3JjX2NoYW5nZV90YXNrKSA9
PSBjdXJyZW50KSB7CisJCXZwOS0+cmVzdW1lX25vdyA9IHRydWU7CisJCXJldHVybjsKKwl9CisK
KwltdXRleF9sb2NrKCZ2cDktPmxvY2spOworCWNvZGVjX3ZwOV9kb19yZXN1bWUoc2Vzcyk7CiAJ
bXV0ZXhfdW5sb2NrKCZ2cDktPmxvY2spOwogfQogCkBAIC0yMTUyLDcgKzIxNjksMTAgQEAgc3Rh
dGljIGlycXJldHVybl90IGNvZGVjX3ZwOV90aHJlYWRlZF9pc3Ioc3RydWN0IGFtdmRlY19zZXNz
aW9uICpzZXNzKQogCiAJY29kZWNfdnA5X2ZldGNoX3JwbShzZXNzKTsKIAlpZiAoY29kZWNfdnA5
X3Byb2Nlc3NfcnBtKHZwOSkpIHsKKwkJdnA5LT5yZXN1bWVfbm93ID0gZmFsc2U7CisJCVdSSVRF
X09OQ0UodnA5LT5zcmNfY2hhbmdlX3Rhc2ssIGN1cnJlbnQpOwogCQlhbXZkZWNfc3JjX2NoYW5n
ZShzZXNzLCB2cDktPndpZHRoLCB2cDktPmhlaWdodCwgMTYpOworCQlXUklURV9PTkNFKHZwOS0+
c3JjX2NoYW5nZV90YXNrLCBOVUxMKTsKIAogCQkvKiBObyBmcmFtZSBpcyBhY3R1YWxseSBwcm9j
ZXNzZWQgKi8KIAkJdnA5LT5jdXJfZnJhbWUgPSBOVUxMOwpAQCAtMjE2NCw2ICsyMTg0LDkgQEAg
c3RhdGljIGlycXJldHVybl90IGNvZGVjX3ZwOV90aHJlYWRlZF9pc3Ioc3RydWN0IGFtdmRlY19z
ZXNzaW9uICpzZXNzKQogCQlpZiAodnA5LT5mcmFtZXNfbnVtKQogCQkJY29kZWNfdnA5X3NhdmVf
cmVmcyh2cDkpOwogCisJCWlmICh2cDktPnJlc3VtZV9ub3cpCisJCQljb2RlY192cDlfZG9fcmVz
dW1lKHNlc3MpOworCiAJCWdvdG8gdW5sb2NrOwogCX0KIAotLSAKMi40My4wCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWls
aW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
