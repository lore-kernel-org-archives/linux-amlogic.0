Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02069606A325
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zBWTRO8P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kJVIyhkDx7jdA9PeOxVhwssiCwRnXpFgi2p33otvEOk=; b=zBWTRO8P9WcHk0P2dAiMZneaxY
	6zY4ScxDXu0vLx4oLPT2VWmY8nl6O61VLhagDMukhhzjol89AuNHHFB54ZAK3nsp4O3hcRSxpLvc4
	P8j9bBT7voanTdVtqL+cFQLrEDRTGsUIdrLAY8B7HW7+utDs1TCksJGttGGsfcEKlbmQrDI2Y6NL4
	UJnItcg3fTW+ZjdQB/QmArQ2DvkM49nRN1pCHZ1G65HH5pVz3H+wDNazpQTffuxQT3Db7zxcW7jF0
	ZiGNfGvuZYA1AXOq5UqTFCT1MxH8N2K9A+b/Cf3NydP2aQIZ8Etgg8j1x/szrg8UPsN0JIPB28skV
	kI7d+gBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNz-00000002qZO-3pZQ;
	Sat, 12 Dec 2026 10:31:27 +0000
Received: from mail-wm1-f52.google.com ([209.85.128.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNe-00000002q8x-3GRJ
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:09 +0000
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so15177025e9.2
        for <linux-amlogic@lists.infradead.org>; Sat, 12 Dec 2026 02:31:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071465; x=1797676265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=;
        b=hvfMlku9OwtYdJY+l7p1r3AjxkDfG//jw8nRx1G3YYhjoF8On9Sx5moddjrZMZFlCN
         EPNwxrTfHNU+fWkgeKwNmRUNAZHXsXRqqSPC+SoxnbuzcAF1jnpUqDPJPlw+4f0Vh76B
         Y6dHYT5x2sf/B587EioRYqjhKeP7TN4jV5K5fz4bErD0Nw8/N+svXqbUuzHPuJxK+fXW
         iVZ3IkvCpaZGVVHFml+EMoGZdJSQPHRc7tSNNLBmh7j6jT+fBBaLVx/f23eVcwT9KRWl
         OlxH5U63waMJ+XxLpCFE93HXsPWIkLxukS1aR5qiQvWkmCScZlOfte3b4RuptY1JGQpL
         0BuQ==
X-Forwarded-Encrypted: i=1; AL+hErEwoFenMOn043DKMqhRKy0nkcPDPQtbBA9wglecuGoNUGtnZXClsd+OWXgyy9Y86eHw7ySiSIx3uuIrbSX/@lists.infradead.org
X-Gm-Message-State: APuU4Z9dxUVpUxmN/gIw2mBW8wNDXksApqKxFbhvuBZPCveZ2YEM+Kyj
	fesIUAKvcwfzPbgoOlxCz1t1W8Doe2KsFtxz4TiC4FvpJRNr7tgcm8Zh
X-Gm-Gg: AZFdTZceT3mMml2er4QxEQnIUyZbEtNmZjxAqgDbDt8IOuTw0w4tgc0SRJSyprxymER
	fxhYkTDbCPj0oBCRZ/5ze19/ZAlvjm0hWrv1pZ2Vq751a0OKU8LN8mWhneN550DsCgqJ4+SM4tZ
	OOCLXdgzL09LbBXscD+aGt1FB1LBWkz/lyx+EuxUwwUDbT+Xq8xrceOtCY0p8jD6gCRMYAPzbgo
	tXumnKZuutB0XhIhERKcUCf+XBl0yDFK6ag/vzfLcZaYu8pEqrhVv4Ub451IU18nchnd/kzBgUW
	kHoQ177rwyT8g/kjtTnGWjRNV5wHTfi5mk7ba6EmSV6yXk539laMhC8AZt72VMgv5GFkDBEwc8R
	IwkoKsrFRCCplPtVdX/88sdMJYvV7u3nJ925E/JviDRtjZj13qrj6M1dERh1WneGbaxuj9fIQw3
	LwNechboy9rRwNunbTbHsnOr1tgL0PcAhRt53VOeKwQCUlemS31x4uFf6Wj0f+XeeqmaiPEHPoe
	EFvgn5cYu+cnSclVZhDL1NSKa1zpHCmRCtTx0tqIX2vI1SSl9evv+U5uMwkj6RHeSRgGfK8ugGZ
	Z4LGNjvyLK1ITcSjqf1zgdu1fv3/N4mI9zDMHlf39rHJapgAs5kVJazkgxF5+z5IuzFJpgsu+t0
	aItmpFZ9yPqVXkzAtaFJqEaRe
X-Received: by 2002:a05:600c:b8d:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bc36816e4amr15178765e9.1.1797071464954;
        Sat, 12 Dec 2026 02:31:04 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:04 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 6/9] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sat, 12 Dec 2026 10:30:52 +0000
Message-ID: <20261212103055.170862-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023107_101502_3A819DAE 
X-CRM114-Status: GOOD (  10.84  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

None of the USB ports of the Khadas VIM4 work. The USB controllers are
not enabled on this board, and the switch that feeds 5V to the two
type-A sockets is never turned on, so a plugged device gets no power.

The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
be a device, which is not supported yet. The board takes its power from
that port and does not supply 5V on it, so a device there needs a
powered hub.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..31868a1b4d4f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -475,6 +475,20 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&usb0 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb1 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb2_phy0 {
+	phy-supply = <&vcc5v0_usb>;
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
