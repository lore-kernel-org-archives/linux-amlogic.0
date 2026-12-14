Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0303606A31D
	for <linux-amlogic@archiver.kernel.org>; Mon, 14 Dec 2026 15:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kJHw8w6D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HT/CE582
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fKS4tt3GMKmKGD7NMKi7E/hQ2t02ZgwQR9ro2+BCngE=; b=kJHw8w6DBjuyazWFZ+Ot5hfD0B
	01exhXhnXHHppXepAmGILkp/0l7odNS3Gs8e4EwCRHVjZu0RJOQTweWzCTNRd+0E7z760dG6+NaVW
	SjsjO2YKb4f72usXDjFxZZkrhCb6mmrdV19BwfrzO9ZlkkFIeY4HzH2YeIdUiRHPxDrAwzK/uFdZF
	vYhPfbpewsNRVETl+lpCzU2AyMk/KaKPrlWGKrwbW0FxMHAbvMxQhvNJseuORrTD2UCKikJxT48T2
	sRtlyXVZGNJBZohAJaWV5zuNMnXzz1nBOIE5td+E8LFQ61RBbcEVfGltvtFmwKdsSoEtwwJVTETJR
	9dpfDlnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd82G-000000084Fv-18pe;
	Mon, 14 Dec 2026 15:32:20 +0000
Received: from mail-yw1-x1133.google.com ([2607:f8b0:4864:20::1133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd82D-000000084Cm-2Ib4
	for linux-amlogic@lists.infradead.org;
	Mon, 14 Dec 2026 15:32:19 +0000
Received: by mail-yw1-x1133.google.com with SMTP id 00721157ae682-8b3402105b9so24152737b3.0
        for <linux-amlogic@lists.infradead.org>; Mon, 14 Dec 2026 07:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797262336; x=1797867136; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JvnerdQWZ4CE/GG4L4qJapyBUXN4//paRsVyWj3ezWU=;
        b=HT/CE582iQdiD+zjXFLXadifpUi4k5Dt5PzGOAPRVAsQl5ASrJ9j0/wAvzwKZv6mxe
         c3NjDrymRhWg2hi+bP0XLC+0l+TQuG5l9P9nWgjAJBlKhiC02VffHlzxU4XTixdh7r5o
         JqVsnDFuNUQV12bQzZ5hOJcxCCB6nVQCWCGTohnq4wswuXFNNc7zIk3TzpFmF2EMgOPG
         lk3faXs4aCOCt5zSL1x7uMlcfRQ6nhqkY33RNAi95m5ATwNsI5OpIapBzcGF0xWtIG91
         lqC9qlBQxOmSu5256cV5Rjjl47795YGB8SRAFfGx5g+K1g92RQIxmWnnAfW4EEDc2lOX
         Fc7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262336; x=1797867136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JvnerdQWZ4CE/GG4L4qJapyBUXN4//paRsVyWj3ezWU=;
        b=UUniZNQVOIr9UwvG52+jgoHK/4QlWVTY5l3R45EZaN6JZcxs6YTTwJQvHEuvOqd1pw
         KWRJvjN4bIXF2psF/5/KfR1fWnsakS8cC/L+A8Y32rzLSRe3avyYuPjJS85phNJhVmxd
         6QyTK3wDxTuNLki87lyD7zkYQs4Wb2quoig0kU2mwL0PeyLHoOkrl/ZmIjQggLksEPeg
         XXedTpdAY4KQBRORwggYjSMb9gmm07s64QY2zhujZc/TBJWkmYscEqo3JjW3bjPkgY9P
         tn7THdpCPlEfnpZr85F03Z1CtMgIX4K7hZg+YrFINZV/gdg/wpxhIEJOMYY7xjfVj7zA
         uShQ==
X-Forwarded-Encrypted: i=1; AL+hErEFQlK+Q/u9rgWHGbyGZMH43+3uHo7TR4Hh6nbIIZiMzkzVPHmnLU5lMyrYUMjqOEN760WySMc7vQ/bk2yV@lists.infradead.org
X-Gm-Message-State: AB4q+uGgKwRtpuwPlpPPQAVdSi5uDGjYkroAIDwrGEVJocaDJCpCV1u7
	zYwY8/KLZgMHXbsFfP3ZT+jKIDL2LySDAi5ypwtySWSXSkmGwsr0zU9C5zIiUiX+EMQ=
X-Gm-Gg: AZFdTZfu8QdJZTuzZXAVZtx2TtJ8tsefjie7IsQ7YH1W6iznB7lVdGUR7j/uYIheG2j
	m1YYQlRQbd39ySGr87pmSxQLCJPrh9Kdb4s69egzTWpq9vwhHdWWn4hhR3PF3oziCmeZjzX7Ukk
	zP9NgPuobUtUHe0Ez6KQ8Jj2gwbPzgIBDmJKsodKoswtYGmtsrCGCtcl3t8vl7F9mdRTDY+ykU6
	t1rZQV4Y2N4gQVlQmcV4BgOmI/6mBW3pONgmfSU5hV4mP7NnO49gl39eOlUThKDVivau5LTpvSs
	VOz8kFvwtBf3qaL6ihtxOSHkz7no1WPNOcmBXVLttkq5mcwmtyTkjf6vb0MIpKhUfFpW51YtbW9
	rWij8b5QyG1tw7raavsPNqD9a32vaESvoSIh3DmoGmjHUWKe+2pGIbl2eYE32Z8/ThijdJ0LAya
	shox3oZN037+QScvZz8TVgLB4OYTMBJ3JF8yNMUTd4F+Izbe9cHG6elJMyeSZph8QUGVmSJziDU
	iST28F6w/nEbdEjt7/9XbwzvbPaemceKz2VmsMDTsLw9aEvv7GQjYWhrUHCiitADqJgWAgB+FRm
	I+i/UzEq+QtDXsiZ3CSWtYJ7tJse1goc
X-Received: by 2002:a05:690c:e142:10b0:8b0:ee4a:326c with SMTP id 00721157ae682-8b7776f08b5mr19795407b3.111.1797262336277;
        Mon, 14 Dec 2026 07:32:16 -0800 (PST)
Received: from [10.0.0.41] ([2001:1308:2636:dc00:b270:c094:9396:69b2])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b848b3dsm26515837b3.35.2026.12.14.07.32.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:32:16 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 14 Dec 2026 11:32:11 -0400
Subject: [PATCH v2 2/2] arm64: dts: amlogic: meson-sm1-khadas-vim3l: Enable
 NPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-vim3l-npu-dts-v2-2-5d6f92845a08@baylibre.com>
References: <20261214-vim3l-npu-dts-v2-0-5d6f92845a08@baylibre.com>
In-Reply-To: <20261214-vim3l-npu-dts-v2-0-5d6f92845a08@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_073217_616649_5EEF57A4 
X-CRM114-Status: UNSURE (   7.51  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the VIPPico v3 NPU of the S905D3 on the Khadas VIM3L.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
index 4e1e9a502666..fbf5136c5631 100644
--- a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
+++ b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
@@ -97,3 +97,7 @@ &usb {
 &sd_emmc_a {
 	sd-uhs-sdr50;
 };
+
+&npu {
+	status = "okay";
+};

-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
