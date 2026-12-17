Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B315606A31D
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 15:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pVadAMP3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fMHMM5Lm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HPMrZhipk7NUS1GZgdhUMhcC02Pu8KFTeFKfwC6Q7qk=; b=pVadAMP330ShVmjGCk+0Y1GbRT
	/U6LNpyvMyV72Pw8zgTPhlUClw5f5JYsYSb7IfcNVfEMDjpE6VLn/hu9QzNdzTZf9nbcYmXvQnjcW
	wvnWb1aghnX0R0+ShxAtfsHDMAi3kQpAZloKqSwY2K6id+bwQqOv6u5WEfmz0RWxrlNHj6aYcWFb7
	YdpsZF0qMibLUPMhtn7T6bd2mAdeAjhkBgIbWMdsGHz0zlG4L/ShZfkIeKZLEtG3Yv0EfPKV+kAWM
	PN1+DPKXfBZZGqFCh+sPoClHA5Kb3m07EqHkmEH7brhzUtIruDpYjlxOhkXudHIu06KloGUbS/q3h
	0S11pZ7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDmH-0000000HFdj-1jsy;
	Thu, 17 Dec 2026 15:52:21 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDmD-0000000HFcj-3rPB
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 15:52:20 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4ec2361c706so535355f8f.3
        for <linux-amlogic@lists.infradead.org>; Thu, 17 Dec 2026 07:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797522736; x=1798127536; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aRyIen0GKNfbm3wuAMwoWYBOeLI+90HVKwiqjoP+lBE=;
        b=fMHMM5Lmbi23Y0eOeIzt89YJK2j4FJlUqBWjCD0eiy+HEtDHiyvFUG/ijE4WUB35C8
         EJuUJgMHuSmbAvNhWt4h4dLpcNjFXmi5nTNuh3wykx1AFFZv3Lv0BeLXalX7mJImek4O
         68HB9ZTexHay+pJBJkkvaa4hzhd8043uZEcgmFlEfFWzuT1gvjQWrzSccInn28Zm5icg
         oPR7IeNhuhq32QIaAtwAhrIsl8mLgT8foGENpXXmJX+D8Kf0T+Q9rI4++RIKRj8VaHrb
         dYZt3NuxfKo/bYZfs+GgK8+DKi4i7CPk6a8pzNXDPElI9XAsEa15n1KkhxYmvc8PPGL7
         BhkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522736; x=1798127536;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aRyIen0GKNfbm3wuAMwoWYBOeLI+90HVKwiqjoP+lBE=;
        b=w2HqA2hRoCF3S5OHstSrhobABlmGiQrOrfR8ReVNWFi4vLVor3tDr2/DSy2zWdrM1X
         pXX58TJKp4uujSS23ftBDOyyFnsfsIJ3cior/esKJWROujjx/Wh6hh/N7n3siJxk9ZGY
         3462EHX19gDunAH879FMRPWrIMjsx5hoCoh2flqPl+dzCs4aAagvHOZh8t/jnivU0aN2
         WyR63aZFS2CWdxdb0UgpND2JRpP3fCkQ1dHg39lOs5EPrXC0rnjtgQqAzjC6Rp5FPvt+
         HyOhspNqU8LXFcl+jybd8NacpmTjyT/+j3lpQYI+BB43GYmuH9fELNO3rO5uKF1rkmZ3
         MKHg==
X-Forwarded-Encrypted: i=1; AL+hErGMjSMJURJizRjSTr6N5aNNFhM7PfUNT4k29/5c8evAHjl3A8VmxMnmUlZ8rTDNOFGW+B1cWHkbEcBxffQu@lists.infradead.org
X-Gm-Message-State: AB4q+uGTd9Eq9PIcYJYNd2DLnna7Ul7KyhKM7ZE+n0xhXqDojWDDv58e
	ok1Cj0MaqX2Y8E2vKFt3gqk1rG4qSs+BmbRBEdcRSLiqWcHxWOSHFk+a5Bj4rg6pQOk=
X-Gm-Gg: AZFdTZdqi3dMSQgA4AlrTwF481K9wdpbN+ZXKMmlfFqUSm8bsBV4CkQ0UnfAqJXuWDN
	w59pVd+pcq4Sgcb/gcTv+R6uXCVUZPwMXGSEdK5MpiBrHDSlWHNvscS9oZciikg+mpypGwSqygC
	Mdih6hGoUigLaftOrdx9XuvHFy15H5RuM8VZlg0sawLgGwm0UBPOfPbCeHKRJ7+id0Jn3jVF96A
	zwPk35sDCGwwIy0EHYNYkaBwI5ZYAeymH19ndwuvEimvVTThNgvVl7q21EYjkjxOsI2OsvYraHf
	X68qrueCFZ7vFwQJepPePY7Zl6XGv8Vy63IWwdkL0JrAbz/iMy9Gvk/pjrpbYspqx93Tg0cihWM
	jEI8V3fQzYebRHp/aY/a4cj1LxTFZmrE5E9myWR17qxoi8fEUe2T8QyE+pEAOQoYVdZtQzZrb/h
	NvsgcwNzXjFoL0ShhtvAEErvgv+MHnK7p6LR2KOuCwxdU4x/CcCFaEsF6EHvzxZJCm50DmBilPl
	acnmMqMz3WMOqq3Z2p8HVlcD5rEoRvQG9d3jIOLCk655QVFdeSR5Icmyu8YOZfmbkUguydsSwgg
	1+OMrqaj8fDLDpAjcKSCsP1+APOMGbKv+1DEy+evfngFfKVciQFuD5IioXX+2wTtqNvgAA==
X-Received: by 2002:a05:6000:4a17:b0:4e5:b38:b72e with SMTP id ffacd0b85a97d-4ec1dc6aa40mr4240174f8f.52.1797522735493;
        Thu, 17 Dec 2026 07:52:15 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec1eaea34bsm5300629f8f.21.2026.12.17.07.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:52:15 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Thu, 17 Dec 2026 16:52:07 +0100
Subject: [PATCH] rtc: meson-vrtc: arm the wake-up alarm at power-off
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-amlogic-shutdown-rtc-v1-1-da21eb89012b@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAyA4VcZORuwZWzgq4iHLM22iLbSdFMYe
 /dVPX6H/9/AJKsYXJoNsqxqmmKFOzXAM8VJUEM1+LPvnHc90vORJmW0eSkhvSPmwuhpCC1T2/W
 BoKavLKN+ftvr7W9bhrtw+b5g3w/TQIrReAAAAA==
X-Change-ID: 20261217-amlogic-shutdown-rtc-2abd4ca467da
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-rtc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2351; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=4omSWi1CUBTkuHK0Jm4PvkCZsoNIqJ1DkMu03HwIToU=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqrHq3k4Nq7bwqWJn+nrvwhMWp52bp7LeJ6qdf3tCpd
 fEs9treUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIlIr2JkaI1ZluyS1hF7tN2j
 7HD36o13vvpOyA22e7PK7mDVmWX3ZzAyvJ/LvzXBqNSM01nLaaWk1qk2vobip2Fua7Yt2nVE43s
 IDwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_075218_142855_2557F309 
X-CRM114-Status: GOOD (  14.24  )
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
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The firmware of Amlogic's system control processor wakes the system the
number of seconds in AO_DEBUG_REG2 after it goes down. The driver writes
it at suspend only, so an alarm set before a power-off, such as with
"rtcwake -m off", never powers the system back on.

Arm the alarm in the shutdown callback as well, at power-off only: on
reboot, the register would keep an alarm for the next power-off.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
Tested with "rtcwake -m off -s 30" on an AML-S905X-CC with Amlogic's
SCP and on an AML-S905D3-CC with a custom SCP.
---
 drivers/rtc/rtc-meson-vrtc.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-meson-vrtc.c b/drivers/rtc/rtc-meson-vrtc.c
index e5f9f05ffee0..bf85f13dd63c 100644
--- a/drivers/rtc/rtc-meson-vrtc.c
+++ b/drivers/rtc/rtc-meson-vrtc.c
@@ -86,7 +86,8 @@ static int meson_vrtc_probe(struct platform_device *pdev)
 	return devm_rtc_register_device(rtc);
 }
 
-static int __maybe_unused meson_vrtc_suspend(struct device *dev)
+/* Hand the pending alarm to the firmware, which wakes the system that many seconds later. */
+static void meson_vrtc_arm_wakeup(struct device *dev)
 {
 	struct meson_vrtc_data *vrtc = dev_get_drvdata(dev);
 
@@ -111,6 +112,11 @@ static int __maybe_unused meson_vrtc_suspend(struct device *dev)
 				alarm_secs);
 		}
 	}
+}
+
+static int __maybe_unused meson_vrtc_suspend(struct device *dev)
+{
+	meson_vrtc_arm_wakeup(dev);
 
 	return 0;
 }
@@ -135,8 +141,16 @@ static const struct of_device_id meson_vrtc_dt_match[] = {
 };
 MODULE_DEVICE_TABLE(of, meson_vrtc_dt_match);
 
+/* The firmware keeps the alarm through power-off and powers the system back on. */
+static void meson_vrtc_shutdown(struct platform_device *pdev)
+{
+	if (system_state == SYSTEM_POWER_OFF)
+		meson_vrtc_arm_wakeup(&pdev->dev);
+}
+
 static struct platform_driver meson_vrtc_driver = {
 	.probe = meson_vrtc_probe,
+	.shutdown = meson_vrtc_shutdown,
 	.driver = {
 		.name = "meson-vrtc",
 		.of_match_table = meson_vrtc_dt_match,

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261217-amlogic-shutdown-rtc-2abd4ca467da

Best regards,
--  
Jerome


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
