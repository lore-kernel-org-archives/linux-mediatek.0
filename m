Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6660606A31A
	for <linux-mediatek@archiver.kernel.org>; Sat, 26 Dec 2026 16:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZKFS/6Je;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9AC84MR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Dmw3fr76LEO+sadKyAbaipgyHxIVb0Bnp+cLHUvy1XY=; b=ZKFS/6JeZf/Ji1rWqOQG46F0+b
	ADBKSRgnicQr4BHIUMWQ40U2EOUM9m9V9qOHWs29Xfz0LwW+6yCcZer7jSmGM8MzinoRpCmplU8+V
	4dKrmJvKe5grNJcBit+q2yoOnOJSHifgaGrvdXtw3G/1eLV3/k2l0Ossocm4v47lvMyDDiDobZIMd
	PU1rlJOZ9IkhotaR5EeoFHmO8Z2O114AfruwN2ybv+8iO8s5372pwFFP6X1uny6bRyAQprUpfn7HZ
	HghTRlXhSW5LLA3iyC/o1zDydWkjmTr5B9t6ouzkDMo6rJyEmnpKcs2Xk7ZYJtW+OdPUcPzx08/lJ
	nX/BLBJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV7Q-0000000015f-3GZb;
	Sat, 26 Dec 2026 16:59:44 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV79-000000000wr-3NaT
	for linux-mediatek@lists.infradead.org;
	Sat, 26 Dec 2026 16:59:31 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38af265f23cso8877421eec.1
        for <linux-mediatek@lists.infradead.org>; Sat, 26 Dec 2026 08:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304366; x=1798909166; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dmw3fr76LEO+sadKyAbaipgyHxIVb0Bnp+cLHUvy1XY=;
        b=g9AC84MRfe5saOp5+VFg45lnuAo2nn/U6vZEHgj2cVdmMglpEDPrG/qOASdaimIS3y
         Ylx1/Ub31B8t4xLy1wnTpN5k56Hl3PCSwRve8rnNK/K96tpxW8B4RxI4s1sAvCYdm+ct
         PuvYEXroQ2oLCJ5FSdl65yvfGw0XfMfDkwOv5iInYhKGLxk74NMAa+jdNCncuwQJZuA4
         TDquuN0gQca7PmHgEHusY0LTodBtEGk5Fj2Fc2NGSKiWa3MmxSlQmD789v18MNapJ6DZ
         xcD5cfs18qOh5/qbEnj7asO/MOrhCNifZ7fKtgxsppnMRD6LceRflISwg/kQWyfDO6KB
         ZgmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304366; x=1798909166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dmw3fr76LEO+sadKyAbaipgyHxIVb0Bnp+cLHUvy1XY=;
        b=EwpL6+vAtLIPWxCi3lAr2f35Hh9i4IGcNRxWkdRqtmJTBb5FuZKDVpXHuMYGJxeE6x
         uQQeJNN13hdgklvSOzRd6o7EUTkVuX7UiRgsi2yHsI/7rvcTbIclzwjLBgSWa4bhVb2d
         jhT0kji8CS7YzHMw4jiKklxTQZzggHFQkMb7wCibkrPZF4pii3M+K7oldVbU0cjyoxSx
         CzxIwT3N5YQmYl4XTLYEvE6u1TWtvSVYH+4j//y+C7P0bM3MsRnd+kx5A++z4IWEleEv
         pMyrK4DHVQDaAyNx48ZbHvMoTZVze89ZR4wJBqtohtaLTLDkA9GGUKWjh+AGJsQVUhw+
         KPsA==
X-Forwarded-Encrypted: i=1; AL+hErFXOhkL/d9oxFardp8VRjSmEtuasXuLZqTnADHbnqcptj+5TKYtcWQRtXFEWHpardubHmaVSbz9s+VOaIQbJg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFL6gknwov25YDhQn6iZ/OB4zjQY6LN42JNWq1/VgOts1FaREgF
	vYFkIOG8r1h8HS+kvg08UtBLYQaSGF8tolnK+j0uuYA8EAHw63YWWs7A
X-Gm-Gg: AZFdTZc3+N2+WIT72Su/qQOWXo4pTMdbm00QDlN5nDi58GUL9qn2qwDO+pT9N+NyBjc
	hMVUKxEUT9o1fCK/o6KSLXQ4lwd3BXoeDGX5Wx+nyd62UhMD3ywEDsOlt/a+XFUEaZ6jk3f1bGn
	VCTRDr7CNB5Fe51N1GuqeGZkoJhDf5nhGF6Nhm71wM0SfhkLyNLyoj+nhSvOzDAU4PNpOOta/RI
	iJdK1pNEZUDTCCqTT/+zVc8yzW2mlwzKY/ChBdgikf/QEEQSqjB+LIlfcfeF52JClXUN7tVJieC
	0BUIvud0jlBKavpn0U81sk1q4MeWrideYM0moy2utvRLGXg2ckSv1Fh20+0wAMFFxL1oJP9YnJ+
	Y/1FRRYxrGs3KOj4EGpo7QuwLZu8GMAOM7X4MbcxLdVsN0bK+eKRlO+hxQSIouSN92iCpXUgkoM
	R2bMiTt5g9BvL68geLN+XKqWARWlUHwgLFxnukx/6UCyqKpa7aR/8Y4bQswiopAn9fC3N1aXE64
	ysPO7dTEMvwTXROnjeaSIOyIMoE9E7MjeK8iTvBJUR0EumFoiZbNl3yJlr5rT0KsZHHJ1At6qK0
	CNNxV/1imp2rSWcUQpiy0DrhsGVgVJcrCWO6GT1N8PrxRYnppirJDQ6r7U4KLonC6wbCJsnk848
	a3JRTcwDPOSWjrvkp2HZr5lw4oFd4/ZWnrKGff5nJ2iu/BCLV3MQxMQGAi6X9DJHKDnLI5g==
X-Received: by 2002:a05:7022:b151:20b0:1c1:56af:d37a with SMTP id a92af1059eb24-1c9b75ff024mr12959126c88.11.1798304366326;
        Sat, 26 Dec 2026 08:59:26 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm69912860c88.5.2026.12.26.08.59.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 08:59:25 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Aryan Sinha <sinha.aryan03@gmail.com>,
	Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] usb: mtu3: Fix unterminated strings in debugfs writes
Date: Sat, 26 Dec 2026 22:27:09 +0530
Message-ID: <20261226165919.2901-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_085928_023148_179C3238 
X-CRM114-Status: GOOD (  12.98  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtu3_probe_write() and ssusb_vbus_write() funnctions copy the user data to a buffer
on the stack and then parses it as an string, but nothing adds the NUL
terminator. Depending on what is it on the stack, a valid value can get
rejected or read wrong.

hence to fix this issue, lets zero the buffers, the copy already leaves the last byte alone.

Fixes: ae07809255d3 ("usb: mtu3: add debugfs interface files")
Fixes: 4aab6ad24a10 ("usb: mtu3: move vbus and mode debugfs interfaces into mtu3_debugfs.c")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/usb/mtu3/mtu3_debugfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/mtu3/mtu3_debugfs.c b/drivers/usb/mtu3/mtu3_debugfs.c
index 165161423..def1b7dc6 100644
--- a/drivers/usb/mtu3/mtu3_debugfs.c
+++ b/drivers/usb/mtu3/mtu3_debugfs.c
@@ -300,7 +300,7 @@ static ssize_t mtu3_probe_write(struct file *file, const char __user *ubuf,
 	struct seq_file *sf = file->private_data;
 	struct mtu3 *mtu = sf->private;
 	const struct debugfs_reg32 *regs = debugfs_get_aux(file);
-	char buf[32];
+	char buf[32] = {};
 	u32 val;
 
 	if (copy_from_user(&buf, ubuf, min_t(size_t, sizeof(buf) - 1, count)))
@@ -470,7 +470,7 @@ static ssize_t ssusb_vbus_write(struct file *file, const char __user *ubuf,
 	struct seq_file *sf = file->private_data;
 	struct ssusb_mtk *ssusb = sf->private;
 	struct otg_switch_mtk *otg_sx = &ssusb->otg_switch;
-	char buf[16];
+	char buf[16] = {};
 	bool enable;
 
 	if (copy_from_user(&buf, ubuf, min_t(size_t, sizeof(buf) - 1, count)))
-- 
2.46.0


